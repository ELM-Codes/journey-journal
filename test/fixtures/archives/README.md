# Golden journey archives

Archives in the shared contract format (docs/DATA_CONTRACT.md §7), contract
schema version 1, archive format version 1. They are written by the mobile
app's exporter from the deterministic fixture journeys in
`apps/mobile/test/contract/fixture_journeys.dart`.

| File | Contents |
|---|---|
| `short_trip.jjarchive` | Two-hour walk in Lyon. Every table filled, all media included, French transcript with English translation |
| `long_trip.jjarchive` | Seven-day Alpine road trip. 1,267 GPS points, 28 photos with only 7 originals included (selected media), daily journal entries plus an overview entry |
| `missing_gps.jjarchive` | Kyoto day with a three-hour GPS gap. Low-accuracy and rejected points, all five `location_source` values, a photo with no capture time, a failed transcription, no weather, no photo originals |
| `timezone_crossing.jjarchive` | Seville to Lisbon. Crosses from UTC+1 to UTC+0 and the 28 March 2027 daylight-saving change, photos either side of local midnight, an `ORIGINAL` → `EDITED` → `TRANSLATION` transcript chain |

Do not edit these files by hand. To regenerate them after an intended change:

```bash
cd apps/mobile
flutter test --update-goldens test/contract/golden_archives_test.dart
```

Then record the change in `database/CHANGELOG.md`. The Studio importer (S1)
uses these archives as test input.
