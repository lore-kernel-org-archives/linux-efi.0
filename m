Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258952;
	b=qvO0rKSZi7fcDOY6melHUk1PeU7LENQkIo+OfjEVhZ3yjEcRCDKCZ5qewx+n0kgHMHeS
	 pzcjgLF1G2lCkruJvRWpDDqOidjetMqC3ENZ3wdNWYxRT5KIeLTCEe8+hN5JjmkfPCfT7
	 87KFwnmUGt3C1Q0ZpRsf6Z+4srp0teB3yMkSsjsTCisbfX+swTtPb2lQs/rYKKmrQPRnC
	 ZKmKvQgznM5JsjnCZ3J9nT5TcQlGh5TMeT1sQs5aGdl+a5VyfTzFY/l3DEnwM4a5HXTPG
	 fMYwmd+mXyHgr4bmoHRaHq448K6vb+gCNqX1H1fgw0QQ678TviatjzbVWE/qbQDbVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258952;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5wE7+BCla0A0dONhiMKQJudKykHrsfF+6n9GMnIOlsU=;
	b=L8DbhqBVsdCMY7LGG2jgpwApn62ipYTxHLk82rro/v4lmpckvYpT21XFp0nSomV/clkz
	 4XtK+Ciu8G7nftoVGjVtR2J4VuGRoHfYjDBFFhg89mtW7v44XqjwdRljGSGNQw/Ae9rUJ
	 cpRRjwjtOskbGYEGAEWiY6HUVhh+dF2sUxPiWPOS9zKay5lRRpHLT1SyVNWqf762IKbZk
	 feyUO7SG2tDs8HcpitAEbMOYJIxX3c2UIj7EaQNljt1HrKlTTHx6QrJUYwfn2tEoaN1s9
	 QJ5c8ZY3RHb3gNAwhKAdiSNc9vmugoT9fuhQSW4Vtptr76W/zAkykBXwcsGKLJNlVPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=LO6PRLhZ;
	arc=none smtp.remote-ip=178.154.239.207
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net [178.154.239.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6428606A32F;
	Mon, 14 Dec 2026 14:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6428606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=LO6PRLhZ
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id 32D0A80726;
	Mon, 14 Dec 2026 17:35:50 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id hZYi4M1aca60-zfm99UZJ;
	Mon, 14 Dec 2026 17:35:49 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797258949;
	bh=5wE7+BCla0A0dONhiMKQJudKykHrsfF+6n9GMnIOlsU=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=LO6PRLhZRo5cc42QpqmBo/yLKXj9KPhfpTOlli4l6O3Y4JkmDM7ehHFFHft/t2oxj
	 dXFik5//JT1zRhFL39GTSVI0BuIisYo+UMOG0cogOg7VmaHfLOiI04ws/GFEJnzOW9
	 yyEu/CWKhFz8/56ZoBPxxHfQ/U8vm7y2p/Kj0DK0=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Mon, 14 Dec 2026 17:34:14 +0300
Subject: [PATCH v4 3/4] drm/simpledrm: validate framebuffer size before
 acquiring aperture
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-efi-earlycon-v4-3-b4b2bb62a6e4@yandex-team.ru>
References: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
In-Reply-To: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
To: Ard Biesheuvel <ardb@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Peter Jones <pjones@redhat.com>, 
 Helge Deller <deller@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
X-Mailer: b4 0.15.2

Check the framebuffer size against the memory resource before
simpledrm acquires the aperture.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 drivers/gpu/drm/sysfb/simpledrm.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/sysfb/simpledrm.c b/drivers/gpu/drm/sysfb/simpledrm.c
index 21ddf4502ecc8..af4ce286fd6c8 100644
--- a/drivers/gpu/drm/sysfb/simpledrm.c
+++ b/drivers/gpu/drm/sysfb/simpledrm.c
@@ -747,6 +747,13 @@ static struct simpledrm_device *simpledrm_device_create(struct drm_driver *drv,
 	if (mem) {
 		void *screen_base;
 
+		if (size > resource_size(mem)) {
+			drm_err(dev,
+				"framebuffer size of %llu exceeds memory range %pr\n",
+				size, mem);
+			return ERR_PTR(-EINVAL);
+		}
+
 		ret = devm_aperture_acquire_for_platform_device(pdev, mem->start,
 								resource_size(mem));
 		if (ret) {
@@ -756,13 +763,6 @@ static struct simpledrm_device *simpledrm_device_create(struct drm_driver *drv,
 
 		drm_dbg(dev, "using system memory framebuffer at %pr\n", mem);
 
-		if (size > resource_size(mem)) {
-			drm_err(dev,
-				"framebuffer size of %llu exceeds memory range %pr\n",
-				size, mem);
-			return ERR_PTR(-EINVAL);
-		}
-
 		screen_base = devm_memremap(dev->dev, mem->start, resource_size(mem), MEMREMAP_WC);
 		if (IS_ERR(screen_base))
 			return screen_base;
@@ -775,6 +775,13 @@ static struct simpledrm_device *simpledrm_device_create(struct drm_driver *drv,
 		if (!res)
 			return ERR_PTR(-EINVAL);
 
+		if (size > resource_size(res)) {
+			drm_err(dev,
+				"framebuffer size of %llu exceeds memory range %pr\n",
+				size, res);
+			return ERR_PTR(-EINVAL);
+		}
+
 		ret = devm_aperture_acquire_for_platform_device(pdev, res->start,
 								resource_size(res));
 		if (ret) {
@@ -796,13 +803,6 @@ static struct simpledrm_device *simpledrm_device_create(struct drm_driver *drv,
 			mem = res;
 		}
 
-		if (size > resource_size(mem)) {
-			drm_err(dev,
-				"framebuffer size of %llu exceeds memory range %pr\n",
-				size, mem);
-			return ERR_PTR(-EINVAL);
-		}
-
 		screen_base = devm_ioremap_wc(&pdev->dev, mem->start, resource_size(mem));
 		if (!screen_base)
 			return ERR_PTR(-ENOMEM);

-- 
2.56.1

