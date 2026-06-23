import 'dart:math';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:nmaxnav_flutter/core/error/exceptions.dart';
import 'package:nmaxnav_flutter/core/network/dio_client.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/features/search/domain/entities/search_result.dart';
import 'package:latlong2/latlong.dart';

/// Remote data source for search using Photon/Nominatim APIs.
class SearchRemoteDataSource {
  final DioClient _dioClient;
  final String _photonApiUrl;
  final String _nominatimApiUrl;
  final Logger _logger;

  SearchRemoteDataSource({
    required DioClient dioClient,
    required String photonApiUrl,
    required String nominatimApiUrl,
    required Logger logger,
  })  : _dioClient = dioClient,
        _photonApiUrl = photonApiUrl,
        _nominatimApiUrl = nominatimApiUrl,
        _logger = logger;

  /// Search for locations using Photon API
  Future<List<SearchResult>> search(SearchOptions options) async {
    try {
      _logger.d('Searching for: ${options.query}');

      final response = await _dioClient.dio.get(
        '$_photonApiUrl/api',
        queryParameters: options.toQueryParams(),
      );

      if (response.statusCode == 200) {
        return _parsePhotonResponse(response.data);
      } else {
        throw ServerException('Search failed: ${response.statusCode}');
      }

    } on DioException catch (e) {
      _logger.e('Search API error: ${e.message}');
      throw ServerException('Search request failed: ${e.message}');
    } catch (error) {
      _logger.e('Search error: $error');
      throw ServerException('Search failed: ${error.toString()}');
    }
  }

  /// Reverse geocode using Nominatim API
  Future<SearchResult> reverseGeocode(LatLng coordinates) async {
    try {
      _logger.d('Reverse geocoding: $coordinates');

      final response = await _dioClient.dio.get(
        '$_nominatimApiUrl/reverse',
        queryParameters: {
          'lat': coordinates.latitude,
          'lon': coordinates.longitude,
          'format': 'json',
          'zoom': 18,
        },
      );

      if (response.statusCode == 200) {
        return _parseNominatimResponse(response.data);
      } else {
        throw ServerException('Reverse geocode failed: ${response.statusCode}');
      }

    } on DioException catch (e) {
      _logger.e('Reverse geocode API error: ${e.message}');
      throw ServerException('Reverse geocode failed: ${e.message}');
    } catch (error) {
      _logger.e('Reverse geocode error: $error');
      throw ServerException('Reverse geocode failed: ${error.toString()}');
    }
  }

  /// Search nearby POIs using Photon API
  Future<List<SearchResult>> searchNearby({
    required LatLng center,
    double radius = 5.0,
    required String category,
    int limit = 10,
  }) async {
    try {
      _logger.d('Searching nearby: $category near $center');

      // Photon API uses axis-aligned bounding box
      final latDelta = radius / 111.0; // Rough conversion to degrees
      final lonDelta = radius / (111.0 * cos(center.latitude * pi / 180));

      final bbox = '${center.longitude - lonDelta},'
                  '${center.latitude - latDelta},'
                  '${center.longitude + lonDelta},'
                  '${center.latitude + latDelta}';

      final response = await _dioClient.dio.get(
        '$_photonApiUrl/api',
        queryParameters: {
          'q': category,
          'bbox': bbox,
          'limit': limit,
          'osm_tag': 'category:$category',
        },
      );

      if (response.statusCode == 200) {
        return _parsePhotonResponse(response.data);
      } else {
        throw ServerException('Nearby search failed: ${response.statusCode}');
      }

    } on DioException catch (e) {
      _logger.e('Nearby search API error: ${e.message}');
      throw ServerException('Nearby search failed: ${e.message}');
    } catch (error) {
      _logger.e('Nearby search error: $error');
      throw ServerException('Nearby search failed: ${error.toString()}');
    }
  }

  /// Get autocomplete suggestions
  Future<List<String>> getSuggestions(
    String query, {
    LatLng? near,
    int limit = 5,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'q': query,
        'limit': limit,
      };
      if (near != null) {
        queryParams['lon'] = near.longitude;
        queryParams['lat'] = near.latitude;
      }

      final response = await _dioClient.dio.get(
        '$_photonApiUrl/api',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final features = response.data['features'] as List;
        return features
            .map((feature) => _extractName(feature))
            .where((name) => name.isNotEmpty)
            .toList();
      } else {
        throw ServerException('Suggestions failed: ${response.statusCode}');
      }

    } catch (error) {
      _logger.e('Suggestions error: $error');
      return [];
    }
  }

  /// Parse Photon API response
  List<SearchResult> _parsePhotonResponse(Map<String, dynamic> data) {
    final features = data['features'] as List;
    return features.map((feature) => _parsePhotonFeature(feature)).toList();
  }

  /// Parse single Photon feature
  SearchResult _parsePhotonFeature(Map<String, dynamic> feature) {
    final geometry = feature['geometry'] as Map<String, dynamic>;
    final coordinates = geometry['coordinates'] as List;
    final properties = feature['properties'] as Map<String, dynamic>;

    final osmType = properties['osm_type'] as String? ?? '';
    final osmKey = properties['osm_key'] as String? ?? '';

    return SearchResult(
      id: properties['osm_id']?.toString() ?? '',
      name: properties['name'] ?? 'Unknown Location',
      address: _formatAddress(properties),
      latitude: (coordinates[1] as num).toDouble(),
      longitude: (coordinates[0] as num).toDouble(),
      type: _parseLocationType(osmType, osmKey),
      category: _parseCategory(properties),
      osmType: osmType,
      osmId: properties['osm_id']?.toString() ?? '',
    );
  }

  /// Parse Nominatim response
  SearchResult _parseNominatimResponse(Map<String, dynamic> data) {
    final address = data['address'] as Map<String, dynamic>? ?? {};

    return SearchResult(
      id: data['osm_id']?.toString() ?? '',
      name: _extractNominatimName(data, address),
      address: _formatNominatimAddress(data, address),
      latitude: (data['lat'] as num).toDouble(),
      longitude: (data['lon'] as num).toDouble(),
      type: _parseLocationType(
        data['osm_type'] as String? ?? '',
        data['type'] as String? ?? '',
      ),
      category: data['type'] as String? ?? 'unknown',
      osmType: data['osm_type'] as String? ?? '',
      osmId: data['osm_id']?.toString() ?? '',
    );
  }

  /// Format address from Photon properties
  String _formatAddress(Map<String, dynamic> properties) {
    final parts = <String>[];

    if (properties['street'] != null) parts.add(properties['street']);
    if (properties['housenumber'] != null) {
      parts.insert(0, properties['housenumber']);
    }
    if (properties['postcode'] != null) parts.add(properties['postcode']);
    if (properties['city'] != null) parts.add(properties['city']);
    if (properties['state'] != null) parts.add(properties['state']);
    if (properties['country'] != null) parts.add(properties['country']);

    return parts.isEmpty ? 'Unknown Location' : parts.join(', ');
  }

  /// Format address from Nominatim data
  String _formatNominatimAddress(Map<String, dynamic> data, Map<String, dynamic> address) {
    final parts = <String>[];

    // Try to use display_name first
    if (data['display_name'] != null) {
      return data['display_name'] as String;
    }

    // Otherwise construct from address components
    if (address['house_number'] != null) parts.add(address['house_number']);
    if (address['road'] != null) parts.add(address['road']);
    if (address['suburb'] != null) parts.add(address['suburb']);
    if (address['city'] != null || address['town'] != null || address['village'] != null) {
      parts.add(address['city'] ?? address['town'] ?? address['village']);
    }
    if (address['state'] != null) parts.add(address['state']);
    if (address['country'] != null) parts.add(address['country']);

    return parts.isEmpty ? 'Unknown Location' : parts.join(', ');
  }

  /// Extract name from feature
  String _extractName(Map<String, dynamic> feature) {
    final properties = feature['properties'] as Map<String, dynamic>;
    return properties['name'] as String? ?? '';
  }

  /// Extract name from Nominatim response
  String _extractNominatimName(Map<String, dynamic> data, Map<String, dynamic> address) {
    if (data['name'] != null) return data['name'] as String;

    // Try common address fields
    if (address['building'] != null) return address['building'];
    if (address['amenity'] != null) return address['amenity'];
    if (address['shop'] != null) return address['shop'];
    if (address['tourism'] != null) return address['tourism'];
    if (address['road'] != null) return address['road'];

    return 'Unknown Location';
  }

  /// Parse location type from OSM data
  LocationType _parseLocationType(String osmType, String osmKey) {
    final type = osmType.toLowerCase();
    final key = osmKey.toLowerCase();

    if (key == 'highway') return LocationType.highway;
    if (key == 'railway') return LocationType.railway;
    if (key == 'water') return LocationType.water;
    if (key == 'natural') return LocationType.natural;
    if (key == 'building') return LocationType.building;
    if (key == 'boundary') return LocationType.boundary;

    // Points of interest
    if (_isPOIKey(key)) return LocationType.poi;

    // Administrative areas
    if (type == 'r' || type == 'relation') {
      if (key.contains('city') || key.contains('town')) return LocationType.city;
      return LocationType.boundary;
    }

    // Streets and addresses
    if (type == 'w' || type == 'way') {
      if (key == 'highway') return LocationType.street;
      return LocationType.address;
    }

    // Nodes
    if (type == 'n' || type == 'node') {
      return LocationType.address;
    }

    return LocationType.unknown;
  }

  /// Parse category from properties
  String _parseCategory(Map<String, dynamic> properties) {
    final osmKey = properties['osm_key'] as String? ?? '';
    final osmValue = properties['osm_value'] as String? ?? '';

    if (osmKey.isNotEmpty) {
      return '$osmKey:$osmValue';
    }

    return 'unknown';
  }

  /// Check if OSM key represents a point of interest
  bool _isPOIKey(String key) {
    const poiKeys = {
      'amenity', 'shop', 'tourism', 'leisure', 'sport',
      'craft', 'emergency', 'healthcare', 'office',
      'public_transport', 'attraction', 'man_made',
    };
    return poiKeys.contains(key);
  }
}
