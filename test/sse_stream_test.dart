import 'package:sse_stream/sse_stream.dart';
import 'package:test/test.dart';

void main() {
  test('basic data event parsing test', () {
    final eventData = 'some mock data here';
    final text = 'data: $eventData\n\n';
    final actual = Stream.fromIterable([text]).transform(SseEventTransformer());
    expect(
        actual,
        emitsInAnyOrder([
          SseEvent(data: eventData),
          emitsDone,
        ]));
  });

  test('multi-line data event parsing test', () {
    final text = 'data: line1\ndata: line2\ndata: line3\n\n';
    final actual = Stream.fromIterable([text]).transform(SseEventTransformer());
    expect(
        actual,
        emitsInAnyOrder([
          SseEvent(data: 'line1\nline2\nline3'),
          emitsDone,
        ]));
  });

  test('multi-line JSON array parsing test', () {
    final text = '''data: [
data:   {"key": "value1"},
data:   {"key": "value2"}
data: ]

''';
    final actual = Stream.fromIterable([text]).transform(SseEventTransformer());
    expect(
        actual,
        emitsInAnyOrder([
          predicate<SseEvent>((e) =>
              e.data == '[\n  {"key": "value1"},\n  {"key": "value2"}\n]'),
          emitsDone,
        ]));
  });

  test('event with id and multi-line data', () {
    final text = 'id: 123\nevent: message\ndata: first line\ndata: second line\n\n';
    final actual = Stream.fromIterable([text]).transform(SseEventTransformer());
    expect(
        actual,
        emitsInAnyOrder([
          predicate<SseEvent>((e) =>
              e.id == '123' &&
              e.name == 'message' &&
              e.data == 'first line\nsecond line'),
          emitsDone,
        ]));
  });
}
