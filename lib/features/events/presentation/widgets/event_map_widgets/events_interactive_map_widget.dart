import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_entity.dart';
import 'package:sistema_abada_capoeira/features/location/presentation/controllers/location_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/user_event_subscription_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/widgets/event_map_widgets/single_event_card_widget.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/widgets/event_map_widgets/multiple_events_map_list_widget.dart';

class EventsInteractiveMapWidget extends StatelessWidget {
  final List<EventEntity> events;

  const EventsInteractiveMapWidget({
    super.key,
    required this.events,
  });

  /// Exibe o BottomSheet tratando a lista de eventos pertencentes à mesma coordenada
  void _showEventsBottomSheet(BuildContext context, List<EventEntity> locationEvents) {
    if (locationEvents.isEmpty) return;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Consumer<UserEventSubscriptionController>(
          builder: (context, controller, child) {
            final subscriptions = controller.subscriptions;

            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).padding.bottom + 16,
              ),
              child: locationEvents.length == 1
                  ? SingleEventMapCardWidget(event:  locationEvents.first, subscriptions: subscriptions)
                  : MultipleEventsMapListWidget(locationEvents: locationEvents, subscriptions: subscriptions),
            );
          },
        );
      },
    );
  }


  /// Agrupa a lista plana de eventos em um Map agrupado por coordenada
  Map<LatLng, List<EventEntity>> _groupEventsByLocation(List<EventEntity> events) {
    final Map<LatLng, List<EventEntity>> grouped = {};

    for (final event in events) {
      // Cria a chave LatLng para o agrupamento
      final key = LatLng(event.latitude, event.longitude);
      
      // Procura se já existe uma chave equivalente (mesma lat e lng)
      final existingKey = grouped.keys.firstWhereOrNull(
        (k) => k.latitude == key.latitude && k.longitude == key.longitude,
      );

      if (existingKey != null) {
        grouped[existingKey]!.add(event);
      } else {
        grouped[key] = [event];
      }
    }

    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.read<LocationController>();
    final userLocation = controller.userLocationEntity;

    LatLng initialCenter;
    double initialZoom = 11;

    final brazilCenter = LatLng(-15.7801, -47.9292);

    if (userLocation == null || userLocation.cityCenterCoordinates == null) {
      initialCenter = brazilCenter;
      initialZoom = 4.5;
    } else {
      initialCenter = LatLng(
        userLocation.cityCenterCoordinates!.latitude,
        userLocation.cityCenterCoordinates!.longitude,
      );
    }

    // Agrupa os eventos por localização única
    final groupedEvents = _groupEventsByLocation(events);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorConstants.borderColor),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: FlutterMap(
          options: MapOptions(
            initialCenter: initialCenter,
            initialZoom: initialZoom,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'br.ufpr.sistema_abada_capoeira',
              tileProvider: NetworkTileProvider(),
            ),
            const RichAttributionWidget(
              attributions: [
                TextSourceAttribution(
                  'OpenStreetMap contributors',
                  onTap: null,
                )
              ],
            ),
            
            // Camada de Marcadores agrupados
            MarkerLayer(
              markers: groupedEvents.entries.map((entry) {
                final point = entry.key;
                final eventsAtLocation = entry.value;
                final hasMultiple = eventsAtLocation.length > 1;

                return Marker(
                  point: point,
                  width: 50,
                  height: 50,
                  alignment: Alignment.topCenter,
                  child: GestureDetector(
                    onTap: () => _showEventsBottomSheet(context, eventsAtLocation),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: ColorConstants.indigoColor,
                          size: 44,
                        ),
                        // Badge indicando a quantidade se houver mais de 1 evento no mesmo ponto
                        if (hasMultiple)
                          Positioned(
                            top: 4,
                            child: CircleAvatar(
                              radius: 9,
                              backgroundColor: Colors.redAccent,
                              child: Text(
                                '${eventsAtLocation.length}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
