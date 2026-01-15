import 'dart:async';
import 'sse_event.dart';

/// Actual parser of SSE events,
/// where each SSE event is multiline [String] splitted by newlines
class SseEventParser extends StreamTransformerBase<List<String>, SseEvent> {
  const SseEventParser();
  @override
  Stream<SseEvent> bind(Stream<List<String>> events) async* {
    await for (var dataLines in events) {
      final eventData = <String, String>{};
      for (var line in dataLines) {
        final colonIndex = line.indexOf(':');
        if (colonIndex < 0) {
          eventData[line] = '';
          continue;
        }
        final name = line.substring(0, colonIndex).trim().toLowerCase();
        final data = line.substring(colonIndex + 1).trim();

        // Fix: 累加多行 data 字段，用换行符连接
        if (name == 'data') {
          if (eventData.containsKey(name)) {
            eventData[name] = '${eventData[name]}\n$data';
          } else {
            eventData[name] = data;
          }
        } else {
          eventData[name] = data;
        }
      }
      yield SseEvent(
          id: eventData['id'],
          name: eventData['event'],
          data: eventData['data']);
    }
  }
}
