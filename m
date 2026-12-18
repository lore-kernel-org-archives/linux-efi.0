Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591127;
	b=1GTr2D8DURWvlwCWl94Oho2kqRLBNMSLvB1ylaDeiDymeKEj16ciDUgbliLGaRpkAZei
	 OcGG/cKV5daZ3MOmVAl9Eu9NLD0oVILkDswPJ9eGdQDJksjhZKBmugnCtTcx4sVR/e75B
	 QcQDE2/hVE67EecZjLMkJU0TvU5r5RQ0CUc/qF3xfB1XPsVSNIDB8dZHNOjoNiWl5bqBI
	 ZjsMC5oX3gxiLBt0tGz6n4TsEOE0p0Q0EW+i3+bLsvk6geYNlQLrh/aYamy7bO7j+Hls+
	 SWVJ7sykOw2JAu1hX7b2ZbBrpOLTsBBkK831SJfRaA5OdYk8kOWhzxDIm/f/zsb3xDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
	b=l+/nY5Xvku+56Jbptgu/8UF1jF4HrBAuZngo/yoO5+nZ47wtOgIyLEBiqlG3rqKg5aWc
	 8XKd74ra6hWIgrqY6m6LbcKJMuRDQihxpHL76Dw0zHlAvuPKvZvWxIHiT0DWhvegs4nsT
	 GNZFWT1w+cocPNpYhfNSs6mP5FG5gtfsAUlzM1DIYdq6XxfwM0Flz6UCKkNzSBh3DpQDv
	 BGnWp43tqFq7rS/wI+I3T+X0I1nNWdHGbYt3MSCpXarN4uVFHQb8tZs1ZbGEDAiHUdPzD
	 RwZ4KsIYsGmleJqInUtgJ7QowAVG72THCPOiFb/LJ0BVclTpnflXGgfaJe6d/KSz+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDtGGhiN;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9531606A686
	for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9531606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDtGGhiN
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so331183f8f.1
        for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 02:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591125; x=1798195925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
        b=aDtGGhiNb6m7YNwhLz7KvKXW8/HknGUNLudaY3LpysD+PQYU3axHiQUSaFVRfDBN81
         DVvEqqb+xknlQtxMowYUFsxmqGlCg7eBq5ubJYBqtAvL1LV/41YdaemVR46lfg3up9/p
         WM4bvLMAnafIgKU954NKkyujPjeWrfMBCq0G3wggCZqu5rCpCBuPcOOsgXbsxPtwFN0D
         su1vgf50APPN8CaggGZ9CxICN1UlhS7UfbCalNDUMekdOQV6He5DHQVNEJPz7MIYmwca
         rgunO+DG0WBXivrqOD/rhSC31nkewKTSsQ3skS/0UFD7bLas0j+BijHRUYuMcAmTQ3WP
         pT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591125; x=1798195925;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
        b=kLiCWRFdM/Id80L7RErfq8NN/yp7mzvks29nO92Fs6WRCQtTzxohLbq3Bd8sNMbUOL
         uGS7Klb60iHJiPQZI3ueOL/DRxN9tKhoSrySTZ0DIfNEGpw83T05RWRbTiXHKHa2wBJY
         Q7dXRofZkRiHewE9KmYPgmAivyHXps+bC93+lUmown2kta+f0CWkOpJehPQ5AgY2AHkV
         XAOoMn3S1RbvzQ8gEYaBqiJMZkxZSJYdKd6/w2GY5N71EL1/QVeFxHwSBggQ87lvvY4n
         Hh/Zst3EbbAbKzEe89MtdMUAB6I/UIWCShcbGY5A8GI2RDJHvt0DO7Eq/aRNfgnEKA0E
         ujJw==
X-Forwarded-Encrypted: i=1; AL+hErFZRxeLZx66YPzDQ3y1RO3ndEtAqkTsfOLGNSHXTtRriQOxtaCnjYWf+0vLi/igGL9DBU6Zmk0ro7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjXD19/q69eH95lWvck7iFGZ+jXllOmcxiieO0YXQzDEMAPJD9
	7zTzk9CIn7I8lgnq3+rGw/rdPjAFKx8Ihw5H/5Rt+ezoLaxm9E3B3el4
X-Gm-Gg: AZFdTZdYHyKgJRi9mfNNVOXjtkLGnItKJcBjuC5KfMLzJtmK1YTEhr4i2CQwGeB2FJw
	ToFwZJLEFYBEVlckwlzrQa98VoIFhGh54SaCMtSjT0ZHVBhV/MGua8OXeeRLdBJ1HKnX/SVLJQO
	rOJQxvzEWjo/OQntnipc9QPKmn0s3S2Da1A1kkto8O4ateoyHkTsL2qw+VZtVXmv3V6PBQkeCrd
	YRCWZs2thFEwryDhGBRw2Rt5IImm6q2S4V40JrhQ76LccNA1Wlm2j7R+EDjVNGqal765wSxPWS+
	p+vDTbF6+/jp7gPXhY6loQj2mX6WfSwJlOqWv3K5yFpwWAogWhlluQ3UimXotQnW4lsntRJuqPk
	N8yC7QZjlj1JTYZJRnLHX0466C3bniYd26cYPd4RhbeUIe8sC1bMKwwQYbnuXL36/s6G7/vJWPU
	DG9O53Rq50EosN862ZN8WtUS4zrX8voNHnJZc3uYjLvimAff2ckHRDWf7sJ+qHWyr6Ic6STgEDV
	my3kbS21iOO6tMQkfvFLuuEz86C78mdgwA67mrgzA/IyCqQhbVR+Ugfj0OQFa1LS3XCXrgdxWHb
	WMj8Jjj5Fn3g8NzxoOVylLSU26PiO7USOnKvrfjiDHj+1twoK3ArY/Ro5hRhF3/oyYZRPlfkIwU
	53g==
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr13118230f8f.10.1797591125107;
        Fri, 18 Dec 2026 02:52:05 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 1/6] drm/clients: Kconfig: indent DRM_CLIENT_DEFAULT with tabs
Date: Fri, 18 Dec 2026 11:51:55 +0100
Message-Id: <20261218105200.1179158-2-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The body of DRM_CLIENT_DEFAULT is indented with spaces, unlike every
other entry in the file. Use tabs, so that the next client added to the
list does not have to pick one or the other.

No functional change.

Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/clients/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/clients/Kconfig b/drivers/gpu/drm/clients/Kconfig
index 6096c623d9d5..8d8bc37ec9f2 100644
--- a/drivers/gpu/drm/clients/Kconfig
+++ b/drivers/gpu/drm/clients/Kconfig
@@ -114,10 +114,10 @@ config DRM_CLIENT_DEFAULT_LOG
 endchoice
 
 config DRM_CLIENT_DEFAULT
-       string
-       depends on DRM_CLIENT
-       default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
-       default "log" if DRM_CLIENT_DEFAULT_LOG
-       default ""
+	string
+	depends on DRM_CLIENT
+	default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
+	default "log" if DRM_CLIENT_DEFAULT_LOG
+	default ""
 
 endmenu
-- 
2.39.5

