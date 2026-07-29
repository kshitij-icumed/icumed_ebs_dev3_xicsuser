CREATE OR REPLACE TRIGGER XICSUSER.iproc_site_changelog_tgr BEFORE
    INSERT ON XICSUSER.XXICU_ICS_SUP_SITE_CHANGE_LOG
    FOR EACH ROW
WHEN ( new.change_log_id IS NULL )
BEGIN
    :new.change_log_id := iproc_site_changelog_seq.nextval;
END;
/
