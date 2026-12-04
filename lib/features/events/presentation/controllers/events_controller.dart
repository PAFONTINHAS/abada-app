import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/utils/region_mapper.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_entity.dart';
import 'package:sistema_abada_capoeira/features/events/domain/usecases/create_event_without_request_usecase.dart';
import 'package:sistema_abada_capoeira/features/events/domain/usecases/get_events_usecase.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_subscription_entity.dart';

class EventsController extends ChangeNotifier{

  final GetEventsUsecase _getEventsUsecase;
  final CreateEventWithoutRequestUsecase _createEventWithoutRequestUsecase;

  EventsController(this._getEventsUsecase, this._createEventWithoutRequestUsecase);

  String _selectedRegion = "Todas";
  String get selectedRegion => _selectedRegion;

  int _selectedViewIndex = 0;
  int get selectedViewIndex => _selectedViewIndex;

  List<EventSubscriptionEntity> _temporarySubscriptionsList = [];
  List<EventSubscriptionEntity> get temporarySubscriptionsList => _temporarySubscriptionsList;
  
  TextEditingController searchBar = TextEditingController();

  List<EventEntity> get filteredEvents {
    
    final currentFilteredEvents =  _events.where((event) {
      // Filtra por região usando o mapeador baseado no state da entidade
      final eventRegion = RegionMapper.getRegionFromState(event.state);
      final matchesRegion = _selectedRegion == 'Todas' || eventRegion == _selectedRegion;

      // Filtra por busca (texto)
      final search = eventSearchController.text.toLowerCase();
      final matchesSearch =
          search.isEmpty ||
          event.eventName.toLowerCase().contains(search) ||
          event.city.toLowerCase().contains(search);

      return matchesRegion && matchesSearch;
    }).toList();

    currentFilteredEvents.sort(
      (a, b) => a.eventInitDate.compareTo(b.eventInitDate),
    );


    return currentFilteredEvents;
  }


  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<EventEntity> _events = [];
  List<EventEntity> get events => _events;

  TextEditingController eventSearchController = TextEditingController();

  void setSelectedRegion(String region){
    _selectedRegion = region;
    notifyListeners();
  }

  void setSelectedViewIndex(int index){
    _selectedViewIndex = index;
    notifyListeners();
  }


  void setEventSearchController(String search){

    eventSearchController.text = search;

    notifyListeners();
  }

  Future<bool> getEventsAndSubscriptions(String userId) async{

    _isLoading = true;
    notifyListeners();

    final result = await _getEventsUsecase.call(userId);

    final bool success = result.fold((failure){
      _errorMessage = failure.message;
      return false;
    }, (fetchedEventsAndSubscriptions){

      _events = List.from(fetchedEventsAndSubscriptions.events);
      _temporarySubscriptionsList = fetchedEventsAndSubscriptions.userSubscriptions;

      return true;
    });

    _isLoading = false;
    notifyListeners();

    return success;
  }

  Future<bool> createdEventWithoutRequest(EventEntity event, File? eventImage) async{

    _isLoading = false;
    _errorMessage = null;

    final result = await _createEventWithoutRequestUsecase.call(event, eventImage, _events);

    final success = result.fold((failure){
      _errorMessage = failure.message;
      return false;
    }, (createdEvent){

      final updatedEventsList = List<EventEntity>.from(_events);

      updatedEventsList.add(createdEvent);

      _events = updatedEventsList;

      return true;
    });

    _isLoading = false;

    notifyListeners();


    return success;
  }

  void clearTemporarySubscriptionsList(){
    _temporarySubscriptionsList.clear();
  }

}