CREATE OR REPLACE TRIGGER XICSUSER.iproc_changelog_tgr BEFORE
    INSERT ON XICSUSER.XXICU_ICS_SUP_CONT_CHANGE_LOG
    FOR EACH ROW
WHEN ( new.change_log_id IS NULL )
BEGIN
    :new.change_log_id := iproc_cont_changelog_seq.nextval;
END;
/
