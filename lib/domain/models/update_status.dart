enum UpdateStatus { upToDate, optional, required }

UpdateStatus decideUpdate({
  required int currentBuild,
  required int minSupportedBuild,
  required int latestBuild,
}) {
  if (currentBuild < minSupportedBuild) return UpdateStatus.required;
  if (currentBuild < latestBuild) return UpdateStatus.optional;
  return UpdateStatus.upToDate;
}