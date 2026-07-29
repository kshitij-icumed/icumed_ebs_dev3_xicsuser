CREATE OR REPLACE TRIGGER XICSUSER.crm_product_changelog_tgr BEFORE
        INSERT ON XICSUSER.XXICU_CRM_PRODUCT_CHANGE_LOG
        FOR EACH ROW
WHEN ( new.change_log_id IS NULL )
BEGIN
        :new.change_log_id := crm_product_changelog_seq.nextval;
    END;
/
