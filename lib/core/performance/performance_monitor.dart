import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

class PerformanceMonitor {
  static final PerformanceMonitor _instance = PerformanceMonitor._internal();
  factory PerformanceMonitor() => _instance;
  PerformanceMonitor._internal();

  final List<FrameTiming> _frameTimings = [];
  int _droppedFrameCount = 0;
  int _totalFrames = 0;
  
  static const int _targetFrameTime = 16;
  static const int _droppedFrameThreshold = 32;

  void initialize() {
    if (kDebugMode) {
      SchedulerBinding.instance.addTimingsCallback(_onFrameTiming);
    }
  }

  void _onFrameTiming(List<FrameTiming> timings) {
    _frameTimings.addAll(timings);
    _totalFrames += timings.length;

    for (final timing in timings) {
      final buildTime = timing.buildDuration.inMilliseconds;
      final rasterTime = timing.rasterDuration.inMilliseconds;
      final totalTime = buildTime + rasterTime;

      if (totalTime > _droppedFrameThreshold) {
        _droppedFrameCount++;
        if (kDebugMode) {
          print('⚠️ Dropped frame detected: ${totalTime}ms (build: ${buildTime}ms, raster: ${rasterTime}ms)');
        }
      }
    }

    if (_frameTimings.length > 1000) {
      _frameTimings.removeRange(0, 500);
    }
  }

  double get droppedFrameRate {
    if (_totalFrames == 0) return 0;
    return (_droppedFrameCount / _totalFrames) * 100;
  }

  int get totalFrames => _totalFrames;
  int get droppedFrames => _droppedFrameCount;

  double get averageFrameTime {
    if (_frameTimings.isEmpty) return 0;
    
    final totalTime = _frameTimings.fold<int>(
      0,
      (sum, timing) => sum + 
        timing.buildDuration.inMilliseconds + 
        timing.rasterDuration.inMilliseconds,
    );
    
    return totalTime / _frameTimings.length;
  }

  void reset() {
    _frameTimings.clear();
    _droppedFrameCount = 0;
    _totalFrames = 0;
  }

  Map<String, dynamic> getMetrics() {
    return {
      'totalFrames': _totalFrames,
      'droppedFrames': _droppedFrameCount,
      'droppedFrameRate': droppedFrameRate.toStringAsFixed(2),
      'averageFrameTime': averageFrameTime.toStringAsFixed(2),
      'targetFrameTime': _targetFrameTime,
    };
  }

  void logMetrics() {
    if (kDebugMode) {
      final metrics = getMetrics();
      print('📊 Performance Metrics:');
      print('  Total Frames: ${metrics['totalFrames']}');
      print('  Dropped Frames: ${metrics['droppedFrames']}');
      print('  Drop Rate: ${metrics['droppedFrameRate']}%');
      print('  Avg Frame Time: ${metrics['averageFrameTime']}ms');
    }
  }

  void dispose() {
    if (kDebugMode) {
      SchedulerBinding.instance.removeTimingsCallback(_onFrameTiming);
    }
  }
}

