CREATE OR REPLACE TRIGGER XICSUSER.cdm_changelog_tgr BEFORE
    INSERT ON XICSUSER.XXICU_ICS_CDM_CUST_CHANGE_LOG
    FOR EACH ROW
WHEN ( new.change_log_id IS NULL )
BEGIN
    :new.change_log_id := cdm_changelog_seq.nextval;
END;
/
