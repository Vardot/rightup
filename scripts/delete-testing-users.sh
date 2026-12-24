#!/bin/usr/env bash

## cd PROJECT_DIR_NAME/recipes/rightup/scripts
## bash delete-testing-users.sh

current_path=$(pwd);
script_path=$(cd "$(dirname "$0")" && pwd);

# Find the project root by looking for the vendor directory.
project_root=$(cd "${script_path}" && while [ ! -d "vendor" ] && [ "$(pwd)" != "/" ]; do cd ..; done && pwd);
# Drupal 12 has no Drush: run PHP against the site with the CI helper.
web_root="${project_root}/web"; [ -d "${project_root}/docroot" ] && web_root="${project_root}/docroot";
dphp="php ${script_path}/ci/drupal-php.php ${web_root}";

# List of default testing users for The Rightup.
#   "name|mail|password|role"
users=(
  "Normal user|test.authenticated@vardot.com|dD.123123ddd|_none_"
  "Content editor|test.content_editor@vardot.com|dD.123123ddd|content_editor"
  "Content admin|test.content_admin@vardot.com|dD.123123ddd|content_admin"
  "SEO admin|test.seo_admin@vardot.com|dD.123123ddd|seo_admin"
  "Site admin|test.site_admin@vardot.com|dD.123123ddd|site_admin"
  "Super admin|test.super_admin@vardot.com|dD.123123ddd|administrator"
)

cd "${web_root}" ;
for user_entry in "${users[@]}"
do
  IFS='|' read -r user_name user_mail user_password user_role <<< "${user_entry}"

  echo " ---------------------------------------------------------------- ";
  echo "      User name: ${user_name}";
  echo "      User mail: ${user_mail}";
  echo "  User password: ${user_password}";
  echo "      User role: ${user_role}";
  echo " ================================================================= ";

  # Deleting the account also deletes its content (node_user_predelete).
  U_NAME="${user_name}" ${dphp} '
    $users = \Drupal::entityTypeManager()->getStorage("user")->loadByProperties(["name" => getenv("U_NAME")]);
    foreach ($users as $u) { $u->delete(); }' ;

done
cd ${current_path};
