// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.

import 'package:flutter_test/flutter_test.dart';
import 'package:taskenda/models/calendar_model.dart';
import 'package:taskenda/models/share_member.dart';
import 'package:taskenda/models/sharing.dart';
import 'package:taskenda/providers/past_share_members_provider.dart';

void main() {
  const me = ShareMember(uid: 'me', email: 'me@x.it');
  const anna = ShareMember(uid: 'anna', email: 'anna@x.it', name: 'Anna');
  const luca = ShareMember(uid: 'luca', email: 'luca@x.it');
  const noEmail = ShareMember(uid: 'ghost', email: '');

  CalendarEventModel event(Sharing sharing) => CalendarEventModel(
    startTime: DateTime(2026),
    endTime: DateTime(2026),
  ).withSharing(sharing);

  test('members of other items, newest first, once, never me', () {
    final mine = event(
      const Sharing(ownerId: 'me', owner: me, collaborators: [anna, noEmail]),
    );
    final theirs = event(
      const Sharing(ownerId: 'luca', owner: luca, collaborators: [me, anna]),
    );
    final result = pastShareMembers([
      (DateTime(2026, 1), mine),
      (DateTime(2026, 6), theirs),
    ], 'me');
    expect(result.map((m) => m.uid), ['luca', 'anna']);
  });

  test('no shared items, no suggestions', () {
    expect(pastShareMembers([(DateTime(2026), event(Sharing.none))], 'me'), []);
  });
}
