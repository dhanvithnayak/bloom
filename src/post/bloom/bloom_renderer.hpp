#include "bloom.hpp"
#include "../../shader/shader.hpp"

class BloomRenderer
{
public:
    BloomRenderer();
    ~BloomRenderer();

    void Init(unsigned int windowWidth, unsigned int windowHeight);
    void Destroy();
    void RenderBloomTexture(unsigned int srcTexture, float filterRadius, unsigned int quadVAO);
    unsigned int BloomTexture();

private:
    void RenderDownsamples(unsigned int srcTexture, unsigned int quadVAO);
    void RenderUpsamples(float filterRadius, unsigned int quadVAO);

    bool mInit;
    bloomFBO mFBO;
    glm::ivec2 mSrcViewportSize;
    glm::vec2 mSrcViewportSizeFloat;
    Shader* mDownsampleShader;
    Shader* mUpsampleShader;
};
