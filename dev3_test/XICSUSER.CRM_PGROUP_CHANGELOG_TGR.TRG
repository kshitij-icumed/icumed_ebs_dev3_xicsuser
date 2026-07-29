CREATE OR REPLACE TRIGGER XICSUSER.crm_pgroup_changelog_tgr BEFORE
        INSERT ON XICSUSER.XXICU_CRM_PGROUP_CHANGE_LOG
        FOR EACH ROW
WHEN ( new.change_log_id IS NULL )
BEGIN
        :new.change_log_id := crm_pgroup_changelog_seq.nextval;
    END;
/
