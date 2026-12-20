import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/core/util/skeleton_loading.dart';
import 'package:memory_gifts/core/widgets/skeleton/skeleton_effect.dart';

class _Cubit extends SafeCubit<String> with SkeletonLoading {
  _Cubit() : super('loading');

  @override
  bool isSkeleton(String state) => state == 'loading';

  void load(String value) => emit(value);
}

void main() {
  test('keeps the skeleton for the minimum duration', () {
    fakeAsync((async) {
      final cubit = _Cubit()..holdSkeleton();
      cubit.load('a');
      cubit.load('b');
      async.elapse(const Duration(milliseconds: 100));
      expect(cubit.state, 'loading');
      async.elapse(SkeletonEffect.minimumDuration);
      expect(cubit.state, 'b');
    });
  });

  test('emits at once once loaded', () {
    fakeAsync((async) {
      final cubit = _Cubit()..holdSkeleton();
      cubit.load('a');
      async.elapse(SkeletonEffect.minimumDuration);
      cubit.load('c');
      expect(cubit.state, 'c');
    });
  });
}
