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

  func testCustomScalePersistence() {
    defer { AppPreferences.Mocked.scalePercent = nil }
    AppPreferences.Mocked.scalePercent = 137
    XCTAssertEqual(AppPreferences.Mocked.scalePercent, 137)
    AppPreferences.Mocked.scalePercent = nil
    XCTAssertNil(AppPreferences.Mocked.scalePercent)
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

    @Storage(key: "mocked.custom-content-scale-percent", defaultValue: nil)
    static var scalePercent: Int?
  }
}
