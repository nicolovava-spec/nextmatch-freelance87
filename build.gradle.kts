plugins {
    id("com.android.application") version "8.7.3" apply false
}

// Kotlin 1.8+ includes the JDK 7/8 extension classes in kotlin-stdlib.
// Exclude the legacy split artifacts globally to prevent duplicate classes.
allprojects {
    configurations.configureEach {
        exclude(group = "org.jetbrains.kotlin", module = "kotlin-stdlib-jdk7")
        exclude(group = "org.jetbrains.kotlin", module = "kotlin-stdlib-jdk8")
        resolutionStrategy.eachDependency {
            if (requested.group == "org.jetbrains.kotlin" &&
                requested.name == "kotlin-stdlib"
            ) {
                useVersion("1.8.22")
                because("Keep Kotlin standard library consistent")
            }
        }
    }
}
