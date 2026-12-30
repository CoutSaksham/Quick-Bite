namespace :admin do
  desc "Create an admin"

  task new: :environment do
    last_admin = User.where(role: 'admin').last
    num = last_admin ? last_admin.email.match(ADMIN_EMAIL_NUM)[1].to_i : 0
    User.create!(email: "admin#{num+1}@quickbite.com", password: 'sakshamgupta', name: "Admin#{num+1}", role: 'admin', confirmed_at: Time.now)
  end
end
