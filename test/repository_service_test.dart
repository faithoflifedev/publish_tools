import 'package:github/github.dart';
import 'package:grinder/grinder.dart';
import 'package:publish_tools/src/service/repository_service.dart';
import 'package:test/test.dart';

void main() {
  test('failed repository deletion throws a GrinderException', () {
    final slug = RepositorySlug('user', 'repo');

    expect(
      () => ensureRepositoryDeletionSucceeded(success: false, slug: slug),
      throwsA(
        isA<GrinderException>().having(
          (error) => error.message,
          'message',
          'Could not delete repository - user/repo',
        ),
      ),
    );
  });

  test('successful repository deletion does not throw', () {
    final slug = RepositorySlug('user', 'repo');

    expect(
      () => ensureRepositoryDeletionSucceeded(success: true, slug: slug),
      returnsNormally,
    );
  });
}
