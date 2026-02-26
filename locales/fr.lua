Locales = Locales or {}
Locales['fr'] = {
    -- ── Général ───────────────────────────────────────────────────────────
    ['not_employee']            = 'Vous ne travaillez pas à la compagnie de téléphone.',
    ['no_permission']           = "Vous n'avez pas la permission de faire cela.",
    ['action_success']          = 'Action effectuée avec succès.',
    ['action_failed']           = "L'action a échoué. Veuillez réessayer.",
    ['invalid_number']          = 'Numéro de téléphone invalide ou inconnu.',
    ['phone_airplane_mode']     = 'Ce téléphone est en mode avion.',
    ['phone_is_dead']           = "La batterie de ce téléphone est à zéro.",
    ['close']                   = 'Fermer',
    ['back']                    = '← Retour',
    ['confirm']                 = 'Confirmer',
    ['cancel']                  = 'Annuler',
    ['yes']                     = 'Oui',
    ['no']                      = 'Non',

    -- ── En-têtes de menus ─────────────────────────────────────────────────
    ['menu_main_header']        = '📱 Terminal de la Compagnie',
    ['menu_main_sub']           = 'Sélectionnez un service',
    ['menu_repair_header']      = '🔧 Réparation & Réinitialisation',
    ['menu_investigate_header'] = '🔍 Investigation de compte',
    ['menu_verify_header']      = '✅ Gérer la certification',
    ['menu_notify_header']      = '📢 Diffusion Compagnie',
    ['menu_app_select_header']  = 'Sélectionner une application',

    -- ── Étiquettes du menu ────────────────────────────────────────────────
    ['menu_activate_label']     = '✅ Activer un téléphone',
    ['menu_activate_desc']      = 'Configurer un nouveau téléphone pour un client',
    ['menu_repair_label']       = '🔧 Réparation / Réinitialisation',
    ['menu_repair_desc']        = 'Réinitialisation usine ou suppression du code PIN',
    ['menu_factory_label']      = '🗑️  Réinitialisation usine',
    ['menu_factory_desc']       = 'Effacer toutes les données — irréversible',
    ['menu_pin_label']          = '🔑 Supprimer le code PIN',
    ['menu_pin_desc']           = 'Retirer le verrou PIN d\'un téléphone',
    ['menu_investigate_label']  = '🔍 Enquêter sur un compte',
    ['menu_investigate_desc']   = 'Rechercher des comptes réseaux sociaux par numéro',
    ['menu_verify_label']       = '✅ Badge de certification',
    ['menu_verify_desc']        = 'Accorder ou révoquer la certification sur une app',
    ['menu_notify_label']       = '📢 Envoyer une diffusion',
    ['menu_notify_desc']        = 'Envoyer une notification à tous les joueurs en ligne',
    ['menu_emergency_label']    = '🚨 Alerte d\'urgence',
    ['menu_emergency_desc']     = "Envoyer une bannière d'alerte à tous les joueurs en ligne",

    -- ── Dialogues de saisie ───────────────────────────────────────────────
    ['input_phone_number']      = 'Numéro de téléphone',
    ['input_phone_placeholder'] = 'ex. 555-1234',
    ['input_firstname']         = 'Prénom du client',
    ['input_lastname']          = 'Nom du client (facultatif)',
    ['input_reason']            = 'Raison (pour les journaux)',
    ['input_reason_placeholder']= 'ex. Appareil endommagé',
    ['input_title']             = 'Titre de la notification',
    ['input_title_placeholder'] = 'ex. Mise à jour du service',
    ['input_message']           = 'Message',
    ['input_message_placeholder']= 'ex. Maintenance prévue ce soir à 3h...',
    ['input_alert_title_ph']    = 'ex. Panne réseau',
    ['input_alert_msg_ph']      = 'ex. Nous rencontrons des problèmes dans votre zone.',
    ['input_username']          = "Nom d'utilisateur",
    ['input_username_ph']       = 'ex. johndoe99',

    -- ── Activation ────────────────────────────────────────────────────────
    ['activate_success']        = 'Le téléphone %s a été activé avec succès !',
    ['activate_fail']           = "Impossible d'activer le téléphone %s.",
    ['activate_fee_charged']    = 'Frais d\'activation de %d$ facturés.',
    ['activate_welcome_sms']    = 'Bienvenue ! Votre téléphone a été activé par %s chez la Compagnie de Téléphone. Contactez-nous si vous avez besoin d\'aide. 📱',

    -- ── Réinitialisation usine ────────────────────────────────────────────
    ['reset_confirm_header']    = '⚠️  Confirmer la réinitialisation',
    ['reset_confirm_desc']      = 'Cela va EFFACER toutes les données du téléphone %s. Cette action est irréversible !',
    ['reset_confirm_btn']       = 'Oui – Réinitialiser %s',
    ['reset_success']           = 'Le téléphone %s a été réinitialisé.',
    ['reset_fail']              = 'Échec de la réinitialisation du téléphone %s.',
    ['reset_owner_notify']      = 'Votre téléphone a été réinitialisé par un technicien.',

    -- ── Réinitialisation PIN ──────────────────────────────────────────────
    ['pin_reset_success']       = 'Code PIN supprimé pour le téléphone %s.',
    ['pin_reset_fail']          = 'Impossible de supprimer le PIN du téléphone %s.',

    -- ── Investigation ─────────────────────────────────────────────────────
    ['investigate_result_header'] = '🔍 Résultat de l\'enquête',
    ['investigate_app']         = 'Application',
    ['investigate_number']      = 'Numéro de téléphone',
    ['investigate_username']    = "Nom d'utilisateur",
    ['investigate_verified']    = 'Certifié',
    ['investigate_no_account']  = 'Aucun compte trouvé pour ce numéro sur %s.',
    ['investigate_yes']         = 'Oui ✅',
    ['investigate_no']          = 'Non ❌',

    -- ── Toggle Certifié ───────────────────────────────────────────────────
    ['verify_by_number_label']  = 'Par numéro de téléphone',
    ['verify_by_number_desc']   = 'Rechercher le nom d\'utilisateur automatiquement',
    ['verify_by_username_label']= "Par nom d'utilisateur",
    ['verify_by_username_desc'] = "Entrer directement le nom d'utilisateur",
    ['verify_grant_label']      = '✅ Accorder le badge certifié',
    ['verify_grant_desc']       = 'Marquer ce compte comme certifié',
    ['verify_revoke_label']     = '❌ Révoquer le badge certifié',
    ['verify_revoke_desc']      = 'Retirer le badge certifié de ce compte',
    ['verify_already_verified'] = '%s (@%s) est déjà certifié.',
    ['verify_not_verified']     = '%s (@%s) n\'est pas certifié actuellement.',
    ['verify_grant_success']    = '✅ Badge certifié accordé à @%s sur %s.',
    ['verify_revoke_success']   = '❌ Badge certifié révoqué pour @%s sur %s.',
    ['verify_fail']             = 'Impossible de mettre à jour la certification de @%s.',
    ['verify_no_app']           = 'Cette application ne supporte pas les badges certifiés.',
    ['verify_no_account']       = 'Aucun compte trouvé pour @%s sur %s.',

    -- ── Diffusion ─────────────────────────────────────────────────────────
    ['notify_success']          = 'Diffusion envoyée à tous les joueurs en ligne.',
    ['notify_fail']             = "Échec de l'envoi de la diffusion.",
    ['emergency_success']       = "Alerte d'urgence envoyée à tous les joueurs en ligne.",

    -- ── Menu radial ───────────────────────────────────────────────────────
    ['radial_open_terminal']    = 'Terminal Téléphone',
    ['radial_quick_activate']   = 'Activation rapide',
    ['radial_quick_reset']      = 'Réinitialisation rapide',
    ['radial_quick_investigate']= 'Enquête rapide',
    ['radial_duty']             = 'Prise / Fin de service',

    -- ── Divers ────────────────────────────────────────────────────────────
    ['on_duty']                 = 'Vous êtes maintenant en service.',
    ['off_duty']                = 'Vous n\'êtes plus en service.',
    ['no_phone_item']           = 'Vous avez besoin d\'un téléphone pour faire cela.',
}
