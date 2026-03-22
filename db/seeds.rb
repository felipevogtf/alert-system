# Permissions — all resource/action combinations
Permission::RESOURCES.each do |resource|
  Permission::ACTIONS.each do |action|
    Permission.find_or_create_by!(resource: resource, action: action)
  end
end

# Superadmin role (global, company_id = nil)
superadmin_role = Role.find_or_create_by!(name: "Superadmin", company: nil) do |r|
  r.description = "Acceso total al sistema"
end
superadmin_role.permissions = Permission.all

# Superadmin user (global, company_id = nil)
User.find_or_create_by!(email_address: "admin@example.com") do |u|
  u.password = "password"
  u.password_confirmation = "password"
  u.role = superadmin_role
end
