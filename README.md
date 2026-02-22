# BJJ Gym SQL Database Project

## Why I Made This
I train jiu jitsu and I might want to own a gym one day, so I wanted my first SQL project to be something real to me.
This helped me learn SQL while building something that feels like an actual academy system.

This is a learning project and part of my SQL/coding journey.

## What's In Here
- `Tables.sql` -> builds the database + tables
- `sample_data.sql` -> loads members, trainers, classes, and payments
- `random_attendance_generator.sql` -> generates attendance data for May 2025
- `test_queries.sql` -> ready-to-run practice/analysis queries

## How To Run (Workbench)
1. Open MySQL Workbench and connect to your local server.
2. Run `Tables.sql`.
3. Run `sample_data.sql`.
4. Run `random_attendance_generator.sql`.
5. Run `test_queries.sql`.

If you rerun `random_attendance_generator.sql`, it clears and regenerates attendance.

## Current Class Schedule (Project Data)
- Monday: `10:00` Beginner Gi, `16:00` Kids Gi, `17:00` Beginner Gi, `19:00` Advanced Gi
- Tuesday: `10:00` Beginner No Gi, `16:00` Kids No Gi, `17:00` Beginner No Gi, `19:00` Advanced No Gi
- Wednesday: `10:00` Beginner No Gi, `16:00` Kids Gi, `17:00` Beginner No Gi, `19:00` Advanced No Gi
- Thursday: `10:00` Beginner Gi, `16:00` Kids No Gi, `17:00` Beginner Gi, `19:00` Open Mat Gi
- Friday: `10:00` Beginner No Gi, `16:00` Kids Gi, `17:00` Beginner No Gi, `19:00` Advanced No Gi
- Saturday: `10:00` Kids Gi, `11:00` Beginner Gi
- Sunday: `10:00` Open Mat

## What I Focused On
- Table design and relationships (members, trainers, classes, payments, attendance)
- Realistic belt/age spreads
- Realistic class schedule patterns
- Querying trends from working data

## What I Learned
- How to build a working SQL database from scratch
- How to write queries and actually pull useful info
- How to move from a online Udemy course into a real project

Built by Clayton Robertson as a real-world SQL learning project based on BJJ academy operations.