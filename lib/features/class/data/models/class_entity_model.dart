import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sistema_abada_capoeira/core/utils/list_converter.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/schedule_entity.dart';
import 'package:sistema_abada_capoeira/features/class/data/models/schedule_entity_model.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_member_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_professor_entity.dart';
import 'package:sistema_abada_capoeira/features/class/data/models/class_professor_entity_model.dart';

class ClassEntityModel extends ClassEntity{

  const ClassEntityModel({
    super.members,
    super.membersQuantity,

    required super.classId,
    required super.unitName,
    required super.schedule,
    required super.professor,
    required super.locationId,
    required super.locationAddress
  }); 


  factory ClassEntityModel.fromSnapshot(DocumentSnapshot document){
    
    final data = document.data() as Map<String, dynamic>;

    final classProfessorEntity = ClassProfessorEntityModel.fromMap(data['professor']);

    final List<ScheduleEntity> schedule = ListConverter.fromDynamicList(
      data['schedule'],
      (map) => ScheduleEntityModel.fromSnapshot(map),
    );

    return ClassEntityModel(
      classId: document.id,
      locationId: data['locationId'],
      unitName: data['unitName'],
      schedule: schedule,
      professor: classProfessorEntity,
      locationAddress: data['locationAddress'],
      membersQuantity: data['membersQuantity'] ?? 0,
      members: []
    );
  }

  factory ClassEntityModel.fromEntity(ClassEntity entity){
    return ClassEntityModel(
      classId: entity.classId,
      unitName: entity.unitName,
      schedule: entity.schedule,
      professor: entity.professor,
      locationId: entity.locationId,
      locationAddress: entity.locationAddress,
      membersQuantity: entity.membersQuantity
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'unitName': unitName,
      'locationId': locationId,
      'schedule': schedule.map((data) => data.toMap()).toList(),
      'professor': professor.toMap(),
      'locationAddress': locationAddress,
      'membersQuantity': membersQuantity
    };
  }

  @override
  ClassEntityModel copyWith({
    String? classId,
    String? locationId,
    String? unitName,
    int? membersQuantity,
    String? locationAddress,
    List<ScheduleEntity>? schedule,
    ClassProfessorEntity? professor,
    List<ClassMemberEntity>? members,

  }){

    return ClassEntityModel(
      classId: classId ?? this.classId,
      members: members ?? this.members,
      unitName: unitName ?? this.unitName,
      schedule: schedule ?? this.schedule,
      professor: professor ?? this.professor, 
      locationId: locationId ?? this.locationId,
      locationAddress: locationAddress ?? this.locationAddress,
      membersQuantity: membersQuantity ?? this.membersQuantity,
    );

  }
}