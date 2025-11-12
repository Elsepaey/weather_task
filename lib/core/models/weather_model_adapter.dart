import 'package:hive_flutter/adapters.dart';
import 'package:jordon_task/core/models/weather_model.dart';

class WeatherModelAdapter extends TypeAdapter<WeatherModel> {
  @override
  final int typeId = 0;

  @override
  WeatherModel read(BinaryReader reader) {
    return WeatherModel(
      cityName: reader.readString(),
      temperature: reader.readDouble(),
      condition: reader.readString(),
      humidity: reader.readInt(),
      windSpeed: reader.readDouble(),
      id: reader.readString(),
      timestamp: DateTime.parse(reader.readString()),
    );
  }

  @override
  void write(BinaryWriter writer, WeatherModel obj) {
    writer.writeString(obj.cityName);
    writer.writeDouble(obj.temperature);
    writer.writeString(obj.condition);
    writer.writeInt(obj.humidity);
    writer.writeDouble(obj.windSpeed);
    writer.writeString(obj.id);
    writer.writeString(obj.timestamp.toIso8601String());
  }
}
