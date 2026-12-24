# frozen_string_literal: true

namespace :automate do
  desc "Reset the ts and cs status for all residents"
  TOKEN = "ab73e7bf6579fdbfe30653bd6b6875a86aab2573495b06604234581584482ea5"

  task get_finishes: :environment do

    #file = File.open(Rails.root.join('lib', 'assets', 'photo.jpg'))

    data = {title: "Something", description: "Else"}.to_json
    header = {
      "Content-Type" => "application/json", 
      'Accept' => '*/*',
      'Authorization'=>"Bearer #{TOKEN}",
       }

    req = Net::HTTP::Get.new("/api/automation/appliances", header)
    req.body = data

    response = Net::HTTP.new("localhost", "3000").start {|http| http.request(req) }
    puts response.body
  end

  task post_finish: :environment do

    #file = File.open("/home/classic/Downloads/Q3_UltimateTV_TriplePlay_Banner_384x223_NoPricing.jpg")

    file = ActionDispatch::Http::UploadedFile.new({
      :filename => 'Q3_UltimateTV_TriplePlay_Banner_384x223_NoPricing.jpg',
      :type => 'image/jpeg',
      :tempfile => File.new("/home/classic/Downloads/Q3_UltimateTV_TriplePlay_Banner_384x223_NoPricing.jpg")
    })

    body = {finish:
             {
                name: "new ceiling",
                description: "shiny",
                finish_type_id: "41",
                finish_manufacturer_id: "24",
                finish_category_id: "6",
                picture: file
             }
           }.to_json

    header = {
      "Content-Type" => "application/json", 
      'Accept' => '*/*',
      'Authorization'=>"Bearer #{TOKEN}",
       }

    req = Net::HTTP::Post.new("/api/automation/finishes", header)
    req.body = body

    response = Net::HTTP.new("localhost", "3000").start {|http| http.request(req) }
    puts response.body
  end


end
