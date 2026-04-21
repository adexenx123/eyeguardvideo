import SwiftUI

/// App Store 預覽圖場景管理
enum PreviewScene: String, CaseIterable {
    // iPhone 場景（10 個）
    case iphone1_homeBasic = "iPhone 1: 首頁基礎版"
    case iphone2_homeRecommended = "iPhone 2: 精選頻道"
    case iphone3_homeCustom = "iPhone 3: 我的頻道"
    case iphone4_homeComplete = "iPhone 4: 完整首頁"
    case iphone5_playerSafe = "iPhone 5: 播放器（安全）"
    case iphone6_playerDanger = "iPhone 6: 播放器（過近）"
    case iphone7_settingsDistance = "iPhone 7: 設定距離"
    case iphone8_settingsChannels = "iPhone 8: 我的頻道清單"
    case iphone9_addChannel = "iPhone 9: 新增頻道"
    case iphone10_paywall = "iPhone 10: 訂閱頁面"

    // iPad 場景（10 個）
    case ipad1_homeBasic = "iPad 1: 首頁基礎版"
    case ipad2_homeRecommended = "iPad 2: 精選頻道"
    case ipad3_homeCustom = "iPad 3: 我的頻道"
    case ipad4_homeComplete = "iPad 4: 完整首頁"
    case ipad5_playerSafe = "iPad 5: 播放器（安全）"
    case ipad6_playerDanger = "iPad 6: 播放器（過近）"
    case ipad7_settingsDistance = "iPad 7: 設定距離"
    case ipad8_settingsChannels = "iPad 8: 我的頻道清單"
    case ipad9_addChannel = "iPad 9: 新增頻道"
    case ipad10_paywall = "iPad 10: 訂閱頁面"
}

/// 推薦頻道模型（用於預覽）
struct RecommendedChannel: Identifiable {
    let id: UUID = UUID()
    let name: String
    let category: String
    let color: Color
    let icon: String
}

// 模擬資料
let recommendedChannels = [
    RecommendedChannel(name: "寶寶巴士", category: "教育", color: Color(red: 0.2, green: 0.6, blue: 0.8), icon: "🎨"),
    RecommendedChannel(name: "Kumon 數學", category: "數學", color: Color(red: 0.7, green: 0.3, blue: 0.8), icon: "🔢"),
    RecommendedChannel(name: "Code.org", category: "程式設計", color: Color(red: 0.8, green: 0.2, blue: 0.2), icon: "💻"),
    RecommendedChannel(name: "國家地理兒童", category: "自然科學", color: Color(red: 0.6, green: 0.8, blue: 0.2), icon: "🌍"),
]

let customChannels = [
    RecommendedChannel(name: "爸爸的頻道", category: "家庭", color: Color(red: 0.4, green: 0.7, blue: 0.5), icon: "👨‍👧"),
    RecommendedChannel(name: "媽媽精選", category: "教育", color: Color(red: 0.9, green: 0.6, blue: 0.3), icon: "👩‍👧"),
]

// MARK: - iPhone 預覽

struct IPhone1_HomeBasicPreview: View {
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text("護眼影音").font(.title2).fontWeight(.bold)
                Spacer()
                Image(systemName: "gearshape.fill").foregroundColor(.blue)
            }.padding(.horizontal, 16).padding(.vertical, 12)

            ScrollView {
                VStack(spacing: 24) {
                    Text("選一個影片 App 開始看吧！").font(.callout).foregroundColor(.secondary)

                    // YouTube 和 YouTube Kids 卡片
                    HStack(spacing: 16) {
                        VStack(spacing: 8) {
                            Image(systemName: "play.circle.fill").font(.system(size: 40)).foregroundColor(.white)
                            Text("YouTube").font(.headline)
                        }.frame(maxWidth: .infinity).frame(height: 120).background(Color(red: 1.0, green: 0.2, blue: 0.2)).foregroundColor(.white).cornerRadius(16)

                        VStack(spacing: 8) {
                            Image(systemName: "person.2.circle.fill").font(.system(size: 40)).foregroundColor(.white)
                            Text("YouTube Kids").font(.headline)
                        }.frame(maxWidth: .infinity).frame(height: 120).background(Color(red: 1.0, green: 0.6, blue: 0.0)).foregroundColor(.white).cornerRadius(16)
                    }.padding(.horizontal, 16)

                    Divider().padding(.horizontal)

                    // 底部設定資訊
                    VStack(spacing: 8) {
                        HStack {
                            Image(systemName: "ruler").font(.caption)
                            Text("安全距離：25 cm").font(.caption)
                            Spacer()
                        }
                        HStack {
                            Image(systemName: "camera.viewfinder").font(.caption)
                            Text("偵測方式：精準模式（ARKit）").font(.caption)
                            Spacer()
                        }
                    }.foregroundColor(.secondary).padding(.horizontal, 16).padding(.vertical, 12)
                }
            }
        }.background(Color(red: 0.98, green: 0.98, blue: 0.98))
    }
}

struct IPhone2_HomeRecommendedPreview: View {
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("護眼影音").font(.title2).fontWeight(.bold)
                Spacer()
                Image(systemName: "gearshape.fill").foregroundColor(.blue)
            }.padding(.horizontal, 16).padding(.vertical, 12)

            ScrollView {
                VStack(spacing: 24) {
                    Text("選一個影片 App 開始看吧！").font(.callout).foregroundColor(.secondary)

                    HStack(spacing: 16) {
                        VStack(spacing: 8) {
                            Image(systemName: "play.circle.fill").font(.system(size: 40)).foregroundColor(.white)
                            Text("YouTube").font(.headline)
                        }.frame(maxWidth: .infinity).frame(height: 120).background(Color(red: 1.0, green: 0.2, blue: 0.2)).foregroundColor(.white).cornerRadius(16)

                        VStack(spacing: 8) {
                            Image(systemName: "person.2.circle.fill").font(.system(size: 40)).foregroundColor(.white)
                            Text("YouTube Kids").font(.headline)
                        }.frame(maxWidth: .infinity).frame(height: 120).background(Color(red: 1.0, green: 0.6, blue: 0.0)).foregroundColor(.white).cornerRadius(16)
                    }.padding(.horizontal, 16)

                    // 新增：精選頻道
                    VStack(alignment: .leading, spacing: 12) {
                        Text("精選頻道").font(.headline).padding(.horizontal, 16)
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(recommendedChannels) { channel in
                                    VStack(spacing: 8) {
                                        Text(channel.icon).font(.system(size: 32))
                                        Text(channel.name).font(.caption).lineLimit(1)
                                    }.frame(width: 80, height: 100).background(channel.color.opacity(0.2)).cornerRadius(12)
                                }
                            }.padding(.horizontal, 16)
                        }
                    }

                    Divider().padding(.horizontal)

                    VStack(spacing: 8) {
                        HStack {
                            Image(systemName: "ruler").font(.caption)
                            Text("安全距離：25 cm").font(.caption)
                            Spacer()
                        }
                        HStack {
                            Image(systemName: "camera.viewfinder").font(.caption)
                            Text("偵測方式：精準模式（ARKit）").font(.caption)
                            Spacer()
                        }
                    }.foregroundColor(.secondary).padding(.horizontal, 16).padding(.vertical, 12)
                }
            }
        }.background(Color(red: 0.98, green: 0.98, blue: 0.98))
    }
}

struct IPhone3_HomeCustomPreview: View {
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("護眼影音").font(.title2).fontWeight(.bold)
                Spacer()
                Image(systemName: "gearshape.fill").foregroundColor(.blue)
            }.padding(.horizontal, 16).padding(.vertical, 12)

            ScrollView {
                VStack(spacing: 24) {
                    Text("選一個影片 App 開始看吧！").font(.callout).foregroundColor(.secondary)

                    HStack(spacing: 16) {
                        VStack(spacing: 8) {
                            Image(systemName: "play.circle.fill").font(.system(size: 40)).foregroundColor(.white)
                            Text("YouTube").font(.headline)
                        }.frame(maxWidth: .infinity).frame(height: 120).background(Color(red: 1.0, green: 0.2, blue: 0.2)).foregroundColor(.white).cornerRadius(16)

                        VStack(spacing: 8) {
                            Image(systemName: "person.2.circle.fill").font(.system(size: 40)).foregroundColor(.white)
                            Text("YouTube Kids").font(.headline)
                        }.frame(maxWidth: .infinity).frame(height: 120).background(Color(red: 1.0, green: 0.6, blue: 0.0)).foregroundColor(.white).cornerRadius(16)
                    }.padding(.horizontal, 16)

                    // 我的頻道
                    VStack(alignment: .leading, spacing: 12) {
                        Text("我的頻道").font(.headline).padding(.horizontal, 16)
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(customChannels) { channel in
                                    VStack(spacing: 8) {
                                        Text(channel.icon).font(.system(size: 32))
                                        Text(channel.name).font(.caption).lineLimit(1)
                                    }.frame(width: 80, height: 100).background(channel.color.opacity(0.2)).cornerRadius(12)
                                }
                            }.padding(.horizontal, 16)
                        }
                    }

                    Divider().padding(.horizontal)

                    VStack(spacing: 8) {
                        HStack {
                            Image(systemName: "ruler").font(.caption)
                            Text("安全距離：25 cm").font(.caption)
                            Spacer()
                        }
                        HStack {
                            Image(systemName: "camera.viewfinder").font(.caption)
                            Text("偵測方式：精準模式（ARKit）").font(.caption)
                            Spacer()
                        }
                    }.foregroundColor(.secondary).padding(.horizontal, 16).padding(.vertical, 12)
                }
            }
        }.background(Color(red: 0.98, green: 0.98, blue: 0.98))
    }
}

struct IPhone4_HomeCompletePreview: View {
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("護眼影音").font(.title2).fontWeight(.bold)
                Spacer()
                Image(systemName: "gearshape.fill").foregroundColor(.blue)
            }.padding(.horizontal, 16).padding(.vertical, 12)

            ScrollView {
                VStack(spacing: 24) {
                    Text("選一個影片 App 開始看吧！").font(.callout).foregroundColor(.secondary)

                    HStack(spacing: 16) {
                        VStack(spacing: 8) {
                            Image(systemName: "play.circle.fill").font(.system(size: 40)).foregroundColor(.white)
                            Text("YouTube").font(.headline)
                        }.frame(maxWidth: .infinity).frame(height: 120).background(Color(red: 1.0, green: 0.2, blue: 0.2)).foregroundColor(.white).cornerRadius(16)

                        VStack(spacing: 8) {
                            Image(systemName: "person.2.circle.fill").font(.system(size: 40)).foregroundColor(.white)
                            Text("YouTube Kids").font(.headline)
                        }.frame(maxWidth: .infinity).frame(height: 120).background(Color(red: 1.0, green: 0.6, blue: 0.0)).foregroundColor(.white).cornerRadius(16)
                    }.padding(.horizontal, 16)

                    // 精選頻道
                    VStack(alignment: .leading, spacing: 12) {
                        Text("精選頻道").font(.headline).padding(.horizontal, 16)
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(recommendedChannels.prefix(3)) { channel in
                                    VStack(spacing: 8) {
                                        Text(channel.icon).font(.system(size: 28))
                                        Text(channel.name).font(.caption2).lineLimit(1)
                                    }.frame(width: 70, height: 90).background(channel.color.opacity(0.2)).cornerRadius(10)
                                }
                            }.padding(.horizontal, 16)
                        }
                    }

                    // 我的頻道
                    VStack(alignment: .leading, spacing: 12) {
                        Text("我的頻道").font(.headline).padding(.horizontal, 16)
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(customChannels) { channel in
                                    VStack(spacing: 8) {
                                        Text(channel.icon).font(.system(size: 28))
                                        Text(channel.name).font(.caption2).lineLimit(1)
                                    }.frame(width: 70, height: 90).background(channel.color.opacity(0.2)).cornerRadius(10)
                                }
                            }.padding(.horizontal, 16)
                        }
                    }

                    Divider().padding(.horizontal)

                    VStack(spacing: 8) {
                        HStack {
                            Image(systemName: "ruler").font(.caption)
                            Text("安全距離：25 cm").font(.caption)
                            Spacer()
                        }
                        HStack {
                            Image(systemName: "camera.viewfinder").font(.caption)
                            Text("偵測方式：精準模式（ARKit）").font(.caption)
                            Spacer()
                        }
                    }.foregroundColor(.secondary).padding(.horizontal, 16).padding(.vertical, 12)
                }
            }
        }.background(Color(red: 0.98, green: 0.98, blue: 0.98))
    }
}

struct IPhone5_PlayerSafePreview: View {
    var body: some View {
        ZStack {
            // 影片背景（模擬播放）
            Color.black

            VStack {
                HStack {
                    Button(action: {}) {
                        Image(systemName: "chevron.left").font(.headline).foregroundColor(.white)
                    }
                    Spacer()
                    Button(action: {}) {
                        Image(systemName: "xmark").font(.headline).foregroundColor(.white)
                    }
                }.padding(16)

                Spacer()

                // 距離指示器（綠色 - 安全）
                VStack(spacing: 8) {
                    ZStack {
                        Circle().stroke(Color.green, lineWidth: 4).frame(width: 80, height: 80)
                        VStack(spacing: 4) {
                            Text("安全").font(.caption).fontWeight(.bold)
                            Text("32 cm").font(.headline)
                        }
                    }
                    Text("保持目前距離").font(.caption).foregroundColor(.white)
                }
                .padding(16)
                .background(Color.black.opacity(0.7))
                .cornerRadius(12)
                .padding(16)

                Spacer()
            }
        }
    }
}

struct IPhone6_PlayerDangerPreview: View {
    var body: some View {
        ZStack {
            Color.black

            // 模糊效果層
            VStack {
                HStack {
                    Button(action: {}) {
                        Image(systemName: "chevron.left").font(.headline).foregroundColor(.white)
                    }
                    Spacer()
                    Button(action: {}) {
                        Image(systemName: "xmark").font(.headline).foregroundColor(.white)
                    }
                }.padding(16)

                Spacer()

                // 距離指示器（紅色 - 過近）
                VStack(spacing: 8) {
                    ZStack {
                        Circle().stroke(Color.red, lineWidth: 4).frame(width: 80, height: 80)
                        VStack(spacing: 4) {
                            Text("太近了").font(.caption).fontWeight(.bold)
                            Text("10 cm").font(.headline)
                        }
                    }
                    Text("請往後退").font(.caption).foregroundColor(.white)
                }
                .padding(16)
                .background(Color.black.opacity(0.7))
                .cornerRadius(12)
                .padding(16)

                Spacer()
            }

            // 模糊覆蓋層
            Color.black.opacity(0.6)
        }
    }
}

struct IPhone7_SettingsDistancePreview: View {
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("設定").font(.title2).fontWeight(.bold)
                Spacer()
            }.padding(.horizontal, 16).padding(.vertical, 12)

            Form {
                Section("安全距離設定") {
                    VStack(spacing: 12) {
                        HStack {
                            Text("目前距離").font(.callout)
                            Spacer()
                            Text("25 cm").font(.headline).foregroundColor(.blue)
                        }
                        Slider(value: .constant(25), in: 20...60).tint(.blue)
                        HStack {
                            Text("20 cm").font(.caption2).foregroundColor(.secondary)
                            Spacer()
                            Text("60 cm").font(.caption2).foregroundColor(.secondary)
                        }
                    }
                }

                Section("偵測方式") {
                    HStack {
                        Text("目前模式")
                        Spacer()
                        Text("精準模式（ARKit）").font(.callout).foregroundColor(.secondary)
                    }
                }
            }
        }
    }
}

struct IPhone8_SettingsChannelsPreview: View {
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("設定").font(.title2).fontWeight(.bold)
                Spacer()
            }.padding(.horizontal, 16).padding(.vertical, 12)

            Form {
                Section("我的頻道清單") {
                    HStack {
                        Image(systemName: "plus.circle.fill").foregroundColor(.blue)
                        Text("新增頻道").font(.callout)
                        Spacer()
                        Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
                    }
                }

                Section {
                    ForEach(customChannels, id: \.id) { channel in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(channel.name).font(.headline)
                            Text("youtube.com/@\(channel.name)").font(.caption).foregroundColor(.secondary)
                        }
                    }
                    .onDelete { _ in }
                }
            }
        }
    }
}

struct IPhone9_AddChannelPreview: View {
    var body: some View {
        NavigationStack {
            Form {
                Section("新增頻道") {
                    TextField("頻道名稱", text: .constant(""))
                    TextField("頻道 URL", text: .constant("https://www.youtube.com/@"))
                        .keyboardType(.URL)
                }

                Section {
                    Button(action: {}) {
                        Text("新增").font(.headline).foregroundColor(.white)
                            .frame(maxWidth: .infinity).frame(height: 44)
                            .background(Color.blue).cornerRadius(8)
                    }
                }
            }
            .navigationTitle("新增頻道")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Paywall 預覽

struct IPhone10_PaywallPreview: View {
    var body: some View {
        VStack(spacing: 0) {
            VStack {
                Text("升級訂閱").font(.title2).fontWeight(.bold)
                Spacer()
                Button(action: {}) {
                    Image(systemName: "xmark").foregroundColor(.black)
                }
            }.frame(height: 50).padding(.horizontal, 16)

            ScrollView {
                VStack(spacing: 24) {
                    VStack(spacing: 8) {
                        Image(systemName: "star.circle.fill").font(.system(size: 60)).foregroundColor(.orange)
                        Text("護眼影音 Premium").font(.title2).fontWeight(.bold)
                        Text("$9.99/年").font(.headline).foregroundColor(.green)
                    }.padding(.vertical, 24)

                    VStack(alignment: .leading, spacing: 16) {
                        Text("功能對比").font(.headline).padding(.horizontal, 16)

                        VStack(spacing: 12) {
                            FeatureRow(icon: "star", name: "精選推薦頻道", included: true)
                            FeatureRow(icon: "plus", name: "自訂頻道清單", included: true)
                            FeatureRow(icon: "chart.bar", name: "使用統計報告", included: true)
                            FeatureRow(icon: "eye", name: "護眼距離偵測", included: true)
                        }.padding(.horizontal, 16)
                    }

                    Button(action: {}) {
                        Text("升級 $9.99/年").font(.headline).foregroundColor(.white)
                            .frame(maxWidth: .infinity).frame(height: 50)
                            .background(Color(red: 1.0, green: 0.2, blue: 0.2))
                            .cornerRadius(12)
                    }.padding(.horizontal, 16)

                    Button(action: {}) {
                        Text("還原購買").font(.callout).foregroundColor(.blue)
                    }.padding(.vertical, 12)
                }
            }
        }.background(Color(red: 0.98, green: 0.98, blue: 0.98))
    }
}

struct FeatureRow: View {
    let icon: String
    let name: String
    let included: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundColor(included ? .green : .gray)
            Text(name)
            Spacer()
            if included {
                Image(systemName: "checkmark.circle.fill").foregroundColor(.green)
            }
        }
    }
}

struct IPad2_HomeRecommendedPreview: View {
    var body: some View {
        HStack(spacing: 0) {
            VStack(spacing: 0) {
                HStack {
                    Text("護眼影音").font(.title2).fontWeight(.bold)
                    Spacer()
                    Image(systemName: "gearshape.fill").foregroundColor(.blue)
                }.padding(.horizontal, 24).padding(.vertical, 16)

                ScrollView {
                    VStack(spacing: 32) {
                        Text("選一個影片 App 開始看吧！").font(.callout).foregroundColor(.secondary)

                        HStack(spacing: 24) {
                            VStack(spacing: 8) {
                                Image(systemName: "play.circle.fill").font(.system(size: 48)).foregroundColor(.white)
                                Text("YouTube").font(.headline)
                            }.frame(maxWidth: .infinity).frame(height: 140).background(Color(red: 1.0, green: 0.2, blue: 0.2)).foregroundColor(.white).cornerRadius(16)

                            VStack(spacing: 8) {
                                Image(systemName: "person.2.circle.fill").font(.system(size: 48)).foregroundColor(.white)
                                Text("YouTube Kids").font(.headline)
                            }.frame(maxWidth: .infinity).frame(height: 140).background(Color(red: 1.0, green: 0.6, blue: 0.0)).foregroundColor(.white).cornerRadius(16)
                        }.padding(.horizontal, 24)

                        VStack(alignment: .leading, spacing: 16) {
                            Text("精選頻道").font(.headline)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(recommendedChannels) { channel in
                                        VStack(spacing: 8) {
                                            Text(channel.icon).font(.system(size: 48))
                                            Text(channel.name).font(.headline).lineLimit(1)
                                        }.frame(width: 120, height: 140).background(channel.color.opacity(0.2)).cornerRadius(12)
                                    }
                                }
                            }
                        }.padding(.horizontal, 24)

                        Divider().padding(.horizontal, 24)

                        VStack(spacing: 8) {
                            HStack {
                                Image(systemName: "ruler").font(.caption)
                                Text("安全距離：25 cm").font(.caption)
                                Spacer()
                            }
                            HStack {
                                Image(systemName: "camera.viewfinder").font(.caption)
                                Text("偵測方式：精準模式（ARKit）").font(.caption)
                                Spacer()
                            }
                        }.foregroundColor(.secondary).padding(.horizontal, 24).padding(.vertical, 16)
                    }
                }
            }
        }.background(Color(red: 0.98, green: 0.98, blue: 0.98))
    }
}

// MARK: - iPad 預覽（橫向）

struct IPad1_HomeBasicPreview: View {
    var body: some View {
        HStack(spacing: 0) {
            VStack(spacing: 0) {
                HStack {
                    Text("護眼影音").font(.title2).fontWeight(.bold)
                    Spacer()
                    Image(systemName: "gearshape.fill").foregroundColor(.blue)
                }.padding(.horizontal, 24).padding(.vertical, 16)

                ScrollView {
                    VStack(spacing: 32) {
                        Text("選一個影片 App 開始看吧！").font(.callout).foregroundColor(.secondary)

                        HStack(spacing: 24) {
                            VStack(spacing: 8) {
                                Image(systemName: "play.circle.fill").font(.system(size: 48)).foregroundColor(.white)
                                Text("YouTube").font(.headline)
                            }.frame(maxWidth: .infinity).frame(height: 140).background(Color(red: 1.0, green: 0.2, blue: 0.2)).foregroundColor(.white).cornerRadius(16)

                            VStack(spacing: 8) {
                                Image(systemName: "person.2.circle.fill").font(.system(size: 48)).foregroundColor(.white)
                                Text("YouTube Kids").font(.headline)
                            }.frame(maxWidth: .infinity).frame(height: 140).background(Color(red: 1.0, green: 0.6, blue: 0.0)).foregroundColor(.white).cornerRadius(16)
                        }.padding(.horizontal, 24)

                        Divider().padding(.horizontal, 24)

                        VStack(spacing: 8) {
                            HStack {
                                Image(systemName: "ruler").font(.caption)
                                Text("安全距離：25 cm").font(.caption)
                                Spacer()
                            }
                            HStack {
                                Image(systemName: "camera.viewfinder").font(.caption)
                                Text("偵測方式：精準模式（ARKit）").font(.caption)
                                Spacer()
                            }
                        }.foregroundColor(.secondary).padding(.horizontal, 24).padding(.vertical, 16)
                    }
                }
            }
        }.background(Color(red: 0.98, green: 0.98, blue: 0.98))
    }
}

struct IPad3_HomeCustomPreview: View {
    var body: some View {
        HStack(spacing: 0) {
            VStack(spacing: 0) {
                HStack {
                    Text("護眼影音").font(.title2).fontWeight(.bold)
                    Spacer()
                    Image(systemName: "gearshape.fill").foregroundColor(.blue)
                }.padding(.horizontal, 24).padding(.vertical, 16)

                ScrollView {
                    VStack(spacing: 32) {
                        Text("選一個影片 App 開始看吧！").font(.callout).foregroundColor(.secondary)

                        HStack(spacing: 24) {
                            VStack(spacing: 8) {
                                Image(systemName: "play.circle.fill").font(.system(size: 48)).foregroundColor(.white)
                                Text("YouTube").font(.headline)
                            }.frame(maxWidth: .infinity).frame(height: 140).background(Color(red: 1.0, green: 0.2, blue: 0.2)).foregroundColor(.white).cornerRadius(16)

                            VStack(spacing: 8) {
                                Image(systemName: "person.2.circle.fill").font(.system(size: 48)).foregroundColor(.white)
                                Text("YouTube Kids").font(.headline)
                            }.frame(maxWidth: .infinity).frame(height: 140).background(Color(red: 1.0, green: 0.6, blue: 0.0)).foregroundColor(.white).cornerRadius(16)
                        }.padding(.horizontal, 24)

                        VStack(alignment: .leading, spacing: 16) {
                            Text("我的頻道").font(.headline)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(customChannels) { channel in
                                        VStack(spacing: 8) {
                                            Text(channel.icon).font(.system(size: 48))
                                            Text(channel.name).font(.headline)
                                        }.frame(width: 120, height: 140).background(channel.color.opacity(0.2)).cornerRadius(12)
                                    }
                                }
                            }
                        }.padding(.horizontal, 24)

                        Divider().padding(.horizontal, 24)

                        VStack(spacing: 8) {
                            HStack {
                                Image(systemName: "ruler").font(.caption)
                                Text("安全距離：25 cm").font(.caption)
                                Spacer()
                            }
                            HStack {
                                Image(systemName: "camera.viewfinder").font(.caption)
                                Text("偵測方式：精準模式（ARKit）").font(.caption)
                                Spacer()
                            }
                        }.foregroundColor(.secondary).padding(.horizontal, 24).padding(.vertical, 16)
                    }
                }
            }
        }.background(Color(red: 0.98, green: 0.98, blue: 0.98))
    }
}

struct IPad4_HomeCompletePreview: View {
    var body: some View {
        HStack(spacing: 0) {
            VStack(spacing: 0) {
                HStack {
                    Text("護眼影音").font(.title2).fontWeight(.bold)
                    Spacer()
                    Image(systemName: "gearshape.fill").foregroundColor(.blue)
                }.padding(.horizontal, 24).padding(.vertical, 16)

                ScrollView {
                    VStack(spacing: 28) {
                        HStack(spacing: 24) {
                            VStack(spacing: 8) {
                                Image(systemName: "play.circle.fill").font(.system(size: 48)).foregroundColor(.white)
                                Text("YouTube").font(.headline)
                            }.frame(maxWidth: .infinity).frame(height: 140).background(Color(red: 1.0, green: 0.2, blue: 0.2)).foregroundColor(.white).cornerRadius(16)

                            VStack(spacing: 8) {
                                Image(systemName: "person.2.circle.fill").font(.system(size: 48)).foregroundColor(.white)
                                Text("YouTube Kids").font(.headline)
                            }.frame(maxWidth: .infinity).frame(height: 140).background(Color(red: 1.0, green: 0.6, blue: 0.0)).foregroundColor(.white).cornerRadius(16)
                        }.padding(.horizontal, 24)

                        HStack(spacing: 24) {
                            VStack(alignment: .leading, spacing: 16) {
                                Text("精選頻道").font(.headline)
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 12) {
                                        ForEach(recommendedChannels.prefix(2)) { channel in
                                            VStack(spacing: 8) {
                                                Text(channel.icon).font(.system(size: 36))
                                                Text(channel.name).font(.caption).lineLimit(1)
                                            }.frame(width: 100, height: 120).background(channel.color.opacity(0.2)).cornerRadius(10)
                                        }
                                    }
                                }
                            }
                            .frame(maxWidth: .infinity)

                            VStack(alignment: .leading, spacing: 16) {
                                Text("我的頻道").font(.headline)
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 12) {
                                        ForEach(customChannels) { channel in
                                            VStack(spacing: 8) {
                                                Text(channel.icon).font(.system(size: 36))
                                                Text(channel.name).font(.caption).lineLimit(1)
                                            }.frame(width: 100, height: 120).background(channel.color.opacity(0.2)).cornerRadius(10)
                                        }
                                    }
                                }
                            }
                            .frame(maxWidth: .infinity)
                        }.padding(.horizontal, 24)
                    }
                }
            }
        }.background(Color(red: 0.98, green: 0.98, blue: 0.98))
    }
}

struct IPad5_PlayerSafePreview: View {
    var body: some View {
        ZStack {
            Color.black

            VStack {
                HStack {
                    Button(action: {}) {
                        Image(systemName: "chevron.left").font(.headline).foregroundColor(.white)
                    }
                    Spacer()
                    Button(action: {}) {
                        Image(systemName: "xmark").font(.headline).foregroundColor(.white)
                    }
                }.padding(24)

                Spacer()

                VStack(spacing: 12) {
                    ZStack {
                        Circle().stroke(Color.green, lineWidth: 6).frame(width: 120, height: 120)
                        VStack(spacing: 8) {
                            Text("安全").font(.headline).fontWeight(.bold)
                            Text("32 cm").font(.title3)
                        }
                    }
                    Text("保持目前距離").font(.headline).foregroundColor(.white)
                }
                .padding(24)
                .background(Color.black.opacity(0.7))
                .cornerRadius(16)
                .padding(24)

                Spacer()
            }
        }
    }
}

struct IPad6_PlayerDangerPreview: View {
    var body: some View {
        ZStack {
            Color.black

            VStack {
                HStack {
                    Button(action: {}) {
                        Image(systemName: "chevron.left").font(.headline).foregroundColor(.white)
                    }
                    Spacer()
                    Button(action: {}) {
                        Image(systemName: "xmark").font(.headline).foregroundColor(.white)
                    }
                }.padding(24)

                Spacer()

                VStack(spacing: 12) {
                    ZStack {
                        Circle().stroke(Color.red, lineWidth: 6).frame(width: 120, height: 120)
                        VStack(spacing: 8) {
                            Text("太近了").font(.headline).fontWeight(.bold)
                            Text("10 cm").font(.title3)
                        }
                    }
                    Text("請往後退").font(.headline).foregroundColor(.white)
                }
                .padding(24)
                .background(Color.black.opacity(0.7))
                .cornerRadius(16)
                .padding(24)

                Spacer()
            }

            Color.black.opacity(0.6)
        }
    }
}

struct IPad7_SettingsDistancePreview: View {
    var body: some View {
        HStack(spacing: 40) {
            VStack(alignment: .leading, spacing: 24) {
                Text("設定").font(.title2).fontWeight(.bold).padding(.horizontal, 24)

                Form {
                    Section("安全距離設定") {
                        VStack(spacing: 16) {
                            HStack {
                                Text("目前距離").font(.callout)
                                Spacer()
                                Text("25 cm").font(.headline).foregroundColor(.blue)
                            }
                            Slider(value: .constant(25), in: 20...60).tint(.blue)
                            HStack {
                                Text("20 cm").font(.caption2).foregroundColor(.secondary)
                                Spacer()
                                Text("60 cm").font(.caption2).foregroundColor(.secondary)
                            }
                        }
                    }

                    Section("偵測方式") {
                        HStack {
                            Text("目前模式")
                            Spacer()
                            Text("精準模式（ARKit）").font(.callout).foregroundColor(.secondary)
                        }
                    }
                }
            }
        }
    }
}

struct IPad8_SettingsChannelsPreview: View {
    var body: some View {
        HStack(spacing: 40) {
            VStack(alignment: .leading, spacing: 24) {
                Text("我的頻道").font(.title2).fontWeight(.bold).padding(.horizontal, 24)

                Form {
                    Section("新增") {
                        HStack {
                            Image(systemName: "plus.circle.fill").foregroundColor(.blue)
                            Text("新增頻道").font(.headline)
                        }
                    }

                    Section("已新增的頻道") {
                        ForEach(customChannels, id: \.id) { channel in
                            HStack {
                                Text(channel.icon).font(.system(size: 28))
                                VStack(alignment: .leading) {
                                    Text(channel.name).font(.headline)
                                    Text("youtube.com/@\(channel.name)").font(.caption).foregroundColor(.secondary)
                                }
                                Spacer()
                            }
                        }
                    }
                }
            }
        }
    }
}

struct IPad9_AddChannelPreview: View {
    var body: some View {
        HStack {
            Spacer()
            VStack(spacing: 24) {
                HStack {
                    Text("新增頻道").font(.title2).fontWeight(.bold)
                    Spacer()
                    Button(action: {}) {
                        Image(systemName: "xmark").foregroundColor(.black)
                    }
                }

                Form {
                    TextField("頻道名稱", text: .constant(""))
                    TextField("頻道 URL", text: .constant("https://www.youtube.com/@"))
                        .keyboardType(.URL)
                }

                Button(action: {}) {
                    Text("新增").font(.headline).foregroundColor(.white)
                        .frame(maxWidth: .infinity).frame(height: 50)
                        .background(Color.blue).cornerRadius(12)
                }

                Button(action: {}) {
                    Text("取消").font(.headline)
                        .frame(maxWidth: .infinity).frame(height: 50)
                        .background(Color(red: 0.95, green: 0.95, blue: 0.95)).cornerRadius(12)
                }
            }
            .padding(40)
            .frame(width: 500)
            .background(Color(red: 0.98, green: 0.98, blue: 0.98))
            Spacer()
        }
    }
}

struct IPad10_PaywallPreview: View {
    var body: some View {
        HStack {
            Spacer()
            VStack(spacing: 32) {
                HStack {
                    Text("升級訂閱").font(.title2).fontWeight(.bold)
                    Spacer()
                    Button(action: {}) {
                        Image(systemName: "xmark").foregroundColor(.black)
                    }
                }

                VStack(spacing: 16) {
                    Image(systemName: "star.circle.fill").font(.system(size: 80)).foregroundColor(.orange)
                    Text("護眼影音 Premium").font(.title).fontWeight(.bold)
                    Text("$9.99/年").font(.title3).foregroundColor(.green)
                }

                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Image(systemName: "star.fill").foregroundColor(.orange).frame(width: 24)
                        Text("精選推薦頻道").font(.headline)
                        Spacer()
                    }
                    HStack {
                        Image(systemName: "plus.circle.fill").foregroundColor(.blue).frame(width: 24)
                        Text("自訂頻道清單").font(.headline)
                        Spacer()
                    }
                    HStack {
                        Image(systemName: "chart.bar").foregroundColor(.green).frame(width: 24)
                        Text("使用統計報告").font(.headline)
                        Spacer()
                    }
                }

                HStack(spacing: 16) {
                    Button(action: {}) {
                        Text("升級 $9.99/年").font(.headline).foregroundColor(.white)
                            .frame(maxWidth: .infinity).frame(height: 50)
                            .background(Color(red: 1.0, green: 0.2, blue: 0.2)).cornerRadius(12)
                    }
                    Button(action: {}) {
                        Text("取消").font(.headline)
                            .frame(maxWidth: .infinity).frame(height: 50)
                            .background(Color(red: 0.95, green: 0.95, blue: 0.95)).cornerRadius(12)
                    }
                }
            }
            .padding(40)
            .frame(width: 600)
            .background(Color(red: 0.98, green: 0.98, blue: 0.98))
            Spacer()
        }
    }
}

// MARK: - 預覽選擇器

struct AppStorePreviewView: View {
    @State private var selectedScene: PreviewScene = .iphone1_homeBasic

    var body: some View {
        NavigationView {
            List(PreviewScene.allCases, id: \.rawValue) { scene in
                NavigationLink(destination: previewContent(for: scene)) {
                    Text(scene.rawValue)
                }
            }.navigationTitle("App Store 預覽圖")
        }
    }

    @ViewBuilder
    func previewContent(for scene: PreviewScene) -> some View {
        switch scene {
        // iPhone 預覽
        case .iphone1_homeBasic:
            IPhone1_HomeBasicPreview()
        case .iphone2_homeRecommended:
            IPhone2_HomeRecommendedPreview()
        case .iphone3_homeCustom:
            IPhone3_HomeCustomPreview()
        case .iphone4_homeComplete:
            IPhone4_HomeCompletePreview()
        case .iphone5_playerSafe:
            IPhone5_PlayerSafePreview()
        case .iphone6_playerDanger:
            IPhone6_PlayerDangerPreview()
        case .iphone7_settingsDistance:
            IPhone7_SettingsDistancePreview()
        case .iphone8_settingsChannels:
            IPhone8_SettingsChannelsPreview()
        case .iphone9_addChannel:
            IPhone9_AddChannelPreview()
        case .iphone10_paywall:
            IPhone10_PaywallPreview()
        // iPad 預覽
        case .ipad1_homeBasic:
            IPad1_HomeBasicPreview()
        case .ipad2_homeRecommended:
            IPad2_HomeRecommendedPreview()
        case .ipad3_homeCustom:
            IPad3_HomeCustomPreview()
        case .ipad4_homeComplete:
            IPad4_HomeCompletePreview()
        case .ipad5_playerSafe:
            IPad5_PlayerSafePreview()
        case .ipad6_playerDanger:
            IPad6_PlayerDangerPreview()
        case .ipad7_settingsDistance:
            IPad7_SettingsDistancePreview()
        case .ipad8_settingsChannels:
            IPad8_SettingsChannelsPreview()
        case .ipad9_addChannel:
            IPad9_AddChannelPreview()
        case .ipad10_paywall:
            IPad10_PaywallPreview()
        }
    }
}

#Preview {
    AppStorePreviewView()
}
