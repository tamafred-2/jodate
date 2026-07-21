allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

subprojects {
    // Force Kotlin compile tasks to target JVM 11
    tasks.matching { it.name.contains("Kotlin") }.configureEach {
        try {
            val method = this.javaClass.getMethod("getKotlinOptions")
            val kotlinOptions = method.invoke(this)
            val setJvmTarget = kotlinOptions.javaClass.getMethod("setJvmTarget", String::class.java)
            setJvmTarget.invoke(kotlinOptions, "11")
        } catch (e: Exception) {
            // Ignore
        }
    }

    // Force Android Java compile options and compileSdk to 36
    val configureAction = Action<Project> {
        val android = extensions.findByName("android")
        if (android != null) {
            try {
                android.javaClass.getMethod("compileSdk", Integer.TYPE).invoke(android, 36)
            } catch (e: Exception) {
                try {
                    android.javaClass.getMethod("setCompileSdkVersion", Integer.TYPE).invoke(android, 36)
                } catch (e2: Exception) {
                    // Ignore
                }
            }
            try {
                val compileOptions = android.javaClass.getMethod("getCompileOptions").invoke(android)
                val setSource = compileOptions.javaClass.getMethod("setSourceCompatibility", JavaVersion::class.java)
                val setTarget = compileOptions.javaClass.getMethod("setTargetCompatibility", JavaVersion::class.java)
                setSource.invoke(compileOptions, JavaVersion.VERSION_11)
                setTarget.invoke(compileOptions, JavaVersion.VERSION_11)
            } catch (e: Exception) {
                // Ignore
            }
        }
    }

    if (state.executed) {
        configureAction.execute(this)
    } else {
        afterEvaluate(configureAction)
    }
}
