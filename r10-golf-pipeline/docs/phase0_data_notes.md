# Phase 0: Data notes
Export 3-4 sessions from the Garmin Golf app (open a session > share icon) and record here:
- Column names and units (yards vs meters, mph vs km/h)
- Date/time format
- Known quirks (commas in club names, missing fields, no range name)
- Anything that differs between sessions

## File Format

## File format
- Exported from the Garmin Golf app (open a session, tap share, send to Google Drive)
- UTF-8 with BOM, so files must be read with `utf-8-sig`
- Separator is detected automatically (tab or comma)
- Row 1 is the header (about 50 columns); row 2 is a units row; data starts on row 3

## Column Names

Date,Player,Club Name,Brand/Model,Club Type,Club Speed,Attack Angle,Club Path,Club Face,Face to Path,Ball Speed,Smash Factor,Launch Angle,Launch Direction,Backspin,Sidespin,Spin Rate,Spin Rate Type,Spin Axis,Apex Height,Carry Distance,Carry Deviation Angle,Carry Deviation Distance,Total Distance,Total Deviation Angle,Total Deviation Distance,Target Total Distance,Target Carry Distance,Note,Tag,Air Density,Temperature,Air Pressure,Relative Humidity,Back Stroke Length,Forward Stroke Length,Target Backswing Time,Target Downswing Time,Backswing Time,Downswing Time,Target Tempo,Swing Tempo,Backswing Length,Hand Plane (back),Hand Plane (down),Wrist Rotation (top),Wrist Rotation,Max Hand Speed,Max Hand Speed At,Hand Transition

## Units

,,,,,[mph],[deg],[deg],[deg],[deg],[mph],,[deg],[deg],[rpm],[rpm],[rpm],,[deg],[yds],[Yards],[deg],[Yards],[Yards],[deg],[Yards],[Yards],[Yards],,,[g/L],[deg F],[kPa],[%],[Inches],[Inches],[sec],[sec],[sec],[sec],,,[clock position],[deg],[deg],[deg],[deg],[mph],[clock position],[deg]

- The app writes both `[yds]` and `[Yards]`, so unit checks are case-insensitive

## Date & Time Formats

M/D/YYYY HH:MM
Example: 12/7/2026 17:11

## Known Quirks

- Units of Measurements has its own seperate row.

- Missing Always: Club Name, Brand Name, Target Total Distance, Target Carry Distance, Note, Tag, Back Stroke Length, Forward Stroke Length, Target Backswing Time, Target Downswing Time, Target Tempo, Backswing Length, Hand Plane (back), Hand Plane (down), Wrist Rotation (top), Wrist Rotation, Max Hand Speed, Max Hand Speed At, Hand Transition

- Data quality flags: missing_club_data, low_smash, high_smash, smash_mismatch, spin_mismatch, bad_numeric

- Missing Sometimes: Attack Angle, Club Path, Club Face, Face to Path

## No IDs in the export
- There is no session ID or shot ID
- Session = source file; shot number = row order in the file; row hash used for duplicate detection





