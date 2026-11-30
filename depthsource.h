#pragma once

#include <QObject>
#include <QTimer>
#include <QtQml/qqmlregistration.h>

// ダミーの制御部：0.1秒ごとに杭の深さを増やして、QMLに知らせる
class DepthSource : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(double depth READ depth NOTIFY depthChanged)

public:
    explicit DepthSource(QObject *parent = nullptr);

    double depth() const;

signals:
    void depthChanged();

private:
    void onTick();

    double m_depth = 0.0;
    QTimer m_timer;
};