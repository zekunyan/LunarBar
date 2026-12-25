//
//  AppPreferencesTests.swift
//  LunarBarMacTests
//
//  Created by cyan on 12/31/23.
//

import XCTest
@testable import LunarBar

@MainActor
final class AppPreferencesTests: XCTestCase {
  func testCustomContentScale() {
    XCTAssertEqual(ContentScale.effectiveScale(preset: .compact, customPercent: nil), 0.9)
    XCTAssertEqual(ContentScale.effectiveScale(preset: .roomy, customPercent: nil), 1.1)
    XCTAssertEqual(ContentScale.effectiveScale(preset: .default, customPercent: 80), 0.8)
    XCTAssertEqual(ContentScale.effectiveScale(preset: .default, customPercent: 125), 1.25)
    XCTAssertEqual(ContentScale.effectiveScale(preset: .default, customPercent: 160), 1.6)
    XCTAssertEqual(ContentScale.effectiveScale(preset: .roomy, customPercent: 79), 1.1)
    XCTAssertEqual(ContentScale.effectiveScale(preset: .compact, customPercent: 161), 0.9)
  }

  func testSwitchingBetweenCustomScaleAndPresets() {
    let preset = AppPreferences.General.contentScale
    let customPercent = AppPreferences.General.customContentScalePercent
    defer {
      AppPreferences.General.contentScale = preset
      AppPreferences.General.customContentScalePercent = customPercent
    }

    AppPreferences.General.selectContentScale(.compact)
    AppPreferences.General.customContentScalePercent = 137
    XCTAssertEqual(AppPreferences.General.activeCustomPercent, 137)
    XCTAssertEqual(AppPreferences.General.effectiveContentScale, 1.37)
    XCTAssertEqual(AppPreferences.General.contentScale, .compact)

    AppPreferences.General.selectContentScale(.roomy)
    XCTAssertNil(AppPreferences.General.customContentScalePercent)
    XCTAssertEqual(AppPreferences.General.effectiveContentScale, 1.1)

    AppPreferences.General.customContentScalePercent = 161
    XCTAssertNil(AppPreferences.General.activeCustomPercent)
    XCTAssertEqual(AppPreferences.General.effectiveContentScale, 1.1)

    AppPreferences.General.customContentScalePercent = 125
    AppPreferences.General.selectContentScale(.default)
    XCTAssertNil(AppPreferences.General.customContentScalePercent)
    XCTAssertEqual(AppPreferences.General.effectiveContentScale, 1)
  }

  func testSetEncodingDecoding() {
    AppPreferences.Mocked.setObjects.removeAll()
    XCTAssertEqual(AppPreferences.Mocked.setObjects, Set())

    AppPreferences.Mocked.setObjects.insert("Foo")
    AppPreferences.Mocked.setObjects.insert("Bar")
    XCTAssertEqual(AppPreferences.Mocked.setObjects, Set(["Foo", "Bar"]))

    AppPreferences.Mocked.setObjects.toggle("Foo")
    XCTAssertEqual(AppPreferences.Mocked.setObjects, Set(["Bar"]))
  }
}

// MARK: - Private

private extension AppPreferences {
  enum Mocked {
    @Storage(key: "mocked.set-objects", defaultValue: Set())
    static var setObjects: Set<String>
  }
}
