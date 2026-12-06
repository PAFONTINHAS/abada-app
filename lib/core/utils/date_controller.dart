
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';

class DateController{

  DateController._();

  static Future<void> selectDateAndHour(BuildContext context, Function(DateTime, TimeOfDay) onSelected) async{
    await selectDate(context, (selectedDate) async{
      await selectTime(context, (selectedTime){
        onSelected(selectedDate, selectedTime);
      });
    });
  }

  static Future<void> selectDate(BuildContext context, Function(DateTime) onDateSelected) async{

    final DateTime? selectedDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if(selectedDate != null){
      onDateSelected(selectedDate);
    }
  }

  static Future<void> selectTime(BuildContext context, Function(TimeOfDay) onTimeSelected) async{

    final TimeOfDay? selectedTime = await showTimePicker(context: context, initialTime: TimeOfDay.now());

    if(selectedTime != null){

      onTimeSelected(selectedTime);
    }
  }

  static String formatDDMMYYYY(DateTime? date) {
    
    if(date == null) return '-';

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year;

    return '$day/$month/$year';
  }

  static String formatDDMMYYYYHM(DateTime? date) {

    if(date == null) return "-";

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year;

    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$day/$month/$year, $hour:$minute';
  }

  static DateTime? toDate(dynamic timestamp) {
    // Se o valor for nulo, retorna nulo imediatamente.
    if (timestamp == null || timestamp is! Timestamp) {
      return null;
    }
    // Se for um Timestamp válido, converte.
    return timestamp.toDate();  
  } 


  static String formatEventDate(DateTime start, DateTime end) {
    final startDay = start.day.toString().padLeft(2, '0');
    final startMonth = start.month.toString().padLeft(2, '0');
    final startYear = start.year.toString();
    final startHour = start.hour.toString().padLeft(2, '0');
    final startMin = start.minute.toString().padLeft(2, '0');

    final endDay = end.day.toString().padLeft(2, '0');
    final endMonth = end.month.toString().padLeft(2, '0');
    final endYear = end.year.toString();
    final endHour = end.hour.toString().padLeft(2, '0');
    final endMin = end.minute.toString().padLeft(2, '0');

    if (startYear == endYear && startMonth == endMonth && startDay == endDay) {
      return '$startDay/$startMonth/$startYear - $startHour:$startMin até $endHour:$endMin';
    } else {
      return '$startDay/$startMonth/$startYear, $startHour:$startMin até $endDay/$endMonth/$endYear, $endHour:$endMin';
    }
  }

  static bool isSameDayAndMonth(DateTime firstDate, DateTime secondDate){
    return firstDate.day == secondDate.day && firstDate.month == secondDate.month;
  }
  
  static bool isSameHourAndMinute(DateTime firstDate, DateTime secondDate){
    return firstDate.hour == secondDate.hour && firstDate.minute == secondDate.minute;
  }

  static bool isSecondDateEarlierThanFirstDate(DateTime firstDate, DateTime secondDate){


    if(secondDate.isBefore(firstDate)){
      LoggingService.displayInfo("Segunda data vem antes da primeira data");
    }
    return secondDate.isBefore(firstDate);
  }

  static bool isSecondDateEqualsToFirstDate(DateTime firstDate, DateTime secondDate){

    LoggingService.displayInfo('''

      First Date: ${firstDate.toString()}
      Second Date: ${secondDate.toString()}


    ''');

    if(isSameHourAndMinute(firstDate, secondDate)){
      LoggingService.displayInfo("Segunda data tem a mesma hora e minuto que a primeira data");
    }
    if(isSameDayAndMonth(firstDate, secondDate)){
      LoggingService.displayInfo("Segunda data tem o mesmo dia que a primeira data");
    }

    return isSameDayAndMonth(firstDate, secondDate) && isSameHourAndMinute(firstDate, secondDate); 
  }
}

