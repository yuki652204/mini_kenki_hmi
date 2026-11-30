#include "depthsource.h"

DepthSource::DepthSource(QObject *parent)
    : QObject(parent)
{
    // 0.1秒ごとに onTick を呼ぶ
    connect(&m_timer, &QTimer::timeout, this, &DepthSource::onTick);
    m_timer.start(100);
}

double DepthSource::depth() const
{
    return m_depth;
}

void DepthSource::onTick()
{
    m_depth += 0.05;
    if (m_depth > 18.0) {
        m_depth = 0.0;   // 18 m を超えたら最初に戻す（練習用）
    }
    emit depthChanged();  // 「深さが変わった」とQMLに知らせる
}