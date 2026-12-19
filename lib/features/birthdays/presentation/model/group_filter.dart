sealed class GroupFilter {
  const GroupFilter();
}

final class AllGroups extends GroupFilter {
  const AllGroups();

  @override
  bool operator ==(Object other) => other is AllGroups;

  @override
  int get hashCode => 0;
}

final class OneGroup extends GroupFilter {
  const OneGroup(this.groupId);

  final String groupId;

  @override
  bool operator ==(Object other) =>
      other is OneGroup && other.groupId == groupId;

  @override
  int get hashCode => groupId.hashCode;
}
