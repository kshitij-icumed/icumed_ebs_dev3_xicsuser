CREATE OR REPLACE TRIGGER XICSUSER.vtx_changelog_tgr BEFORE
    INSERT ON XICSUSER.XXICU_ICS_VTX_CUST_CHANGE_LOG
    FOR EACH ROW
WHEN ( new.change_log_id IS NULL )
BEGIN
    :new.change_log_id := vtx_changelog_seq.nextval;
END;
/
