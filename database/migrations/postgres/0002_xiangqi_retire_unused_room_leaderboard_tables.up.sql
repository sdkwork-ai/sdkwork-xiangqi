-- sdkwork:migration
-- id: 0002_xiangqi_retire_unused_room_leaderboard_tables
-- engine: postgres
-- module: xiangqi
-- purpose: Retire unused generator tables. The Xiangqi runtime repository only reads and writes xq_match; room and leaderboard tables are generator leftovers with no reader or writer.
-- reversible: false
-- rollback: forward-fix
-- transactional: true
-- lock: exclusive
-- lock_timeout: 2s
-- statement_timeout: 30s

BEGIN;

DROP TABLE IF EXISTS xq_room;
DROP TABLE IF EXISTS xq_leaderboard;

COMMIT;
