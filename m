Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437040;
	b=TiDQCtxx86Lt8NJWGAPKK4Xiu+l3SwabvwX99GPOsUniyk+Cyty0eaVskIWzimvKumsq
	 Ti5dMfLUp4zWJnqwZHI01MKN2FEt0y0YOHzHTQLibt0CC1R3FP64tGuWKlj6dUpW11ejb
	 7bAtQih4TQrqD/YvvpjW4QYFga67fkyMqNzF0Fcyay0YPetlbAUzDjtEkisZQ4ThkT73Q
	 31DJ7QQskKCyQsLnAv1KGvtH0q58vOFsJrjKl3McnsVxGuPcBpNSnAXIXWddKEJVWOclZ
	 EVeNkcylWb/NcyiCYrYYxL0nkDvIrDurm0QgStrxAd6ZdiNUJBP3+bKsR1Xs3DSZJwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437040;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NFPFWX70XmVltGVpO7yG5y88Cxp6xMeHbavRrus/Ajw=;
	b=ueLHHrIL/BmFWncQlQ4EBgYtPHfzG7R+p1sFobxGoEJWcAPehmC4PR3Aqoko774MYVM8
	 B6ZLM4rpTNPFuvne3Y1dUOGRxG3Sl+ZtqjtZXZyxF1yEWyg1HXf9CwOvgmgBRVh7Lgp7d
	 3CGoP0DawTYNVO1OAt5U6K3XUjPjUFKp1q7c8PsAQyynDnIfNR1xPN5CsZdUJAWD4EUBg
	 5Ic6lIaQSG0Lv3o4UvSFErDe2T6mTSEh0Gk7cAuMl2BO7XwdijprPU/VRclfK7jc9xy8f
	 WFZCKlpmPAu++ki/jxjHk4xaP4v853mqqgKvruUUvg5KK6xsZyCrO1c046+R1y6IUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=tcwMDYRM;
	arc=none smtp.remote-ip=178.154.239.207
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net [178.154.239.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F31606A329;
	Wed, 16 Dec 2026 16:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F31606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=tcwMDYRM
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id C466F80885;
	Wed, 16 Dec 2026 19:03:52 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id l3co0l8aLqM0-YoQE4vXv;
	Wed, 16 Dec 2026 19:03:52 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797437032;
	bh=NFPFWX70XmVltGVpO7yG5y88Cxp6xMeHbavRrus/Ajw=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=tcwMDYRMqKgPV9Ai+RbIC+UULV+REd31LslcuVsXP4bp+J5LSID/sCSHmnflvSE51
	 ywrrv4FX4VsefJakPOlQoKK/z1gT0W4e87LjwI+IQyhAOy9tMKy2x0r6gYPBz6ajf/
	 2CZDkZTbyEMyCs8gzWmcmcyP8O5+yDuOkZqKFKUU=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Wed, 16 Dec 2026 19:03:14 +0300
Subject: [PATCH v5 2/4] fbdev: acquire firmware framebuffer apertures
 before mapping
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
Message-Id: <20261216-efi-earlycon-v5-2-f6be4b2914b0@yandex-team.ru>
References: <20261216-efi-earlycon-v5-0-f6be4b2914b0@yandex-team.ru>
In-Reply-To: <20261216-efi-earlycon-v5-0-f6be4b2914b0@yandex-team.ru>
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

efifb and simplefb acquire their framebuffer apertures after mapping
the framebuffer. Ensure acquisition goes ahead of mapping, so each
driver claims the range before accessing it.

Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 drivers/video/fbdev/efifb.c    | 12 +++++++-----
 drivers/video/fbdev/simplefb.c | 22 ++++++++++++----------
 2 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/drivers/video/fbdev/efifb.c b/drivers/video/fbdev/efifb.c
index 6361861b3ccf3..28295829932b1 100644
--- a/drivers/video/fbdev/efifb.c
+++ b/drivers/video/fbdev/efifb.c
@@ -478,6 +478,13 @@ static int efifb_probe(struct platform_device *dev)
 			mem_flags &= md.attribute;
 		}
 	}
+
+	err = devm_aperture_acquire_for_platform_device(dev, par->base, par->size);
+	if (err) {
+		pr_err("efifb: cannot acquire aperture\n");
+		goto err_release_fb;
+	}
+
 	if (mem_flags & EFI_MEMORY_WC)
 		info->screen_base = ioremap_wc(efifb_fix.smem_start,
 					       efifb_fix.smem_len);
@@ -569,11 +576,6 @@ static int efifb_probe(struct platform_device *dev)
 		goto err_unmap;
 	}
 
-	err = devm_aperture_acquire_for_platform_device(dev, par->base, par->size);
-	if (err) {
-		pr_err("efifb: cannot acquire aperture\n");
-		goto err_fb_dealloc_cmap;
-	}
 	err = devm_register_framebuffer(&dev->dev, info);
 	if (err < 0) {
 		pr_err("efifb: cannot register framebuffer\n");
diff --git a/drivers/video/fbdev/simplefb.c b/drivers/video/fbdev/simplefb.c
index 60e5dcec201ff..bcda04a048bde 100644
--- a/drivers/video/fbdev/simplefb.c
+++ b/drivers/video/fbdev/simplefb.c
@@ -599,17 +599,11 @@ static int simplefb_probe(struct platform_device *pdev)
 	par->size = info->fix.smem_len;
 
 	info->fbops = &simplefb_ops;
-	info->screen_base = ioremap_wc(info->fix.smem_start,
-				       info->fix.smem_len);
-	if (!info->screen_base) {
-		ret = -ENOMEM;
-		goto error_fb_release;
-	}
 	info->pseudo_palette = par->palette;
 
 	ret = simplefb_clocks_get(par, pdev);
 	if (ret < 0)
-		goto error_unmap;
+		goto error_fb_release;
 
 	ret = simplefb_regulators_get(par, pdev);
 	if (ret < 0)
@@ -637,24 +631,32 @@ static int simplefb_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "Unable to acquire aperture: %d\n", ret);
 		goto error_genpds;
 	}
+
+	info->screen_base = ioremap_wc(info->fix.smem_start,
+				       info->fix.smem_len);
+	if (!info->screen_base) {
+		ret = -ENOMEM;
+		goto error_genpds;
+	}
+
 	ret = register_framebuffer(info);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Unable to register simplefb: %d\n", ret);
-		goto error_genpds;
+		goto error_unmap;
 	}
 
 	dev_info(&pdev->dev, "fb%d: simplefb registered!\n", info->node);
 
 	return 0;
 
+error_unmap:
+	iounmap(info->screen_base);
 error_genpds:
 	simplefb_detach_genpds(par);
 error_regulators:
 	simplefb_regulators_destroy(par);
 error_clocks:
 	simplefb_clocks_destroy(par);
-error_unmap:
-	iounmap(info->screen_base);
 error_fb_release:
 	framebuffer_release(info);
 error_release_mem_region:

-- 
2.56.1

