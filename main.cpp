#include <QGuiApplication> // boilerPlate
#include <QQmlApplicationEngine> // boilerPlate

int main(int argc, char *argv[]) {
    qputenv("QML_XHR_ALLOW_FILE_READ", "1"); // boilerplate
    qputenv("QT_QUICK_CONTROLS_STYLE", "Basic"); // boilerplate

    QGuiApplication app(argc, argv); // boilerPlate
    QQmlApplicationEngine engine; // boilerPlate

    QObject::connect( 
        &engine, &QQmlApplicationEngine::objectCreationFailed, &app, // boilerPlate
        []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection); // boilerPlate

    engine.loadFromModule("ui", "Main"); // boilerPlate
    return app.exec(); // boilerPlate
}