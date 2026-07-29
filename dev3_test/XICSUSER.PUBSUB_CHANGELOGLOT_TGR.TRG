CREATE OR REPLACE TRIGGER XICSUSER.pubsub_changeloglot_tgr BEFORE
    INSERT ON XICSUSER.XXICU_ICS_PUB_LOT_CHANGE_LOG
    FOR EACH ROW
WHEN ( new.change_log_id IS NULL )
BEGIN
    :new.change_log_id := pubsub_lot_changelog_seq.nextval;
END;
/
