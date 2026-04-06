// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'market_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MarketDataAdapter extends TypeAdapter<MarketData> {
  @override
  final int typeId = 0;

  @override
  MarketData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MarketData(
      cropName: fields[0] as String,
      currentPrice: fields[1] as double,
      previousPrice: fields[2] as double,
      mandiName: fields[3] as String,
      lastUpdated: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, MarketData obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.cropName)
      ..writeByte(1)
      ..write(obj.currentPrice)
      ..writeByte(2)
      ..write(obj.previousPrice)
      ..writeByte(3)
      ..write(obj.mandiName)
      ..writeByte(4)
      ..write(obj.lastUpdated);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MarketDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
