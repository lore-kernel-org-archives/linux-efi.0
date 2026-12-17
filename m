Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496855;
	b=g+nKRHPRLrk8C16+zhFiJZ7LJM+aBWxKKQtF8J/bZN+3b8NXj1sa2c0LoR9p5zw4QJFP
	 wDNIzXX5hrZFxUfd/s62mIC0VpG4yk+gNFDdrgNldvdFuk5WuAuvKgbIJXuesrTe2qPuB
	 c9ll1rwlGUgMEoWzLu6cInD4B7DUq/Yhi9BBdt+nk0tD6JZxA65kF85sU0SBX5bc478qB
	 mMwER/tjLAZLG8UbhkqsFsJ9VR62S9rMriO+aqBszuc7ZUGp+YehX4kyPnc65ggcShlEE
	 Ue8CHfg3m4uzVK3CThvzt4mMHxB/dEdYNThRyw4ZRc0aq9uL2tGjzRWcCjZzecwsg+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
	b=LR6iJx54g2iiiuCxWyh6/ZVH3HGr30ChItQoB4ZfsKhwRtF67LXqgBlyCnP7NWnZnI3s
	 C0zywaGQun2/lU8zxonVEQeIsEaA5VDGXxLEOSpgQpUICoSu50GfaHkSPdegJhggyexuC
	 8EM4e5w+eRhhc8/xkN2GWrJ2cScrbW2SLLl+nt85em7gAy93u1rpVGwTvabOIaT4wnBhx
	 iSrRZ4Mzxi9w38BvccVMcC1rLdho6arQlGZRRvqbh+qCn53kHgip8MrXDtLAffGz5rx8g
	 owuLTPN2YZQ7zNZYg3e9AwO0ilG1X6zKiJqWuodVCHypm8D9U5/VyeU0YLiFhEKUgrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/2IkIWw";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F218606A6AD
	for <linux-efi@vger.kernel.org>; Thu, 17 Dec 2026 08:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F218606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/2IkIWw
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6906415e9.1
        for <linux-efi@vger.kernel.org>; Thu, 17 Dec 2026 00:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496854; x=1798101654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
        b=k/2IkIWwF/T/57VUtymau/ZzTJ1ffx1mQuEvy1zplo8HGBcr8/3MNVfdjQhZJf/Ozm
         t/AXiG33WMcGhhikCwrht+NHOC7Z4fwort81v4D0qbUVTioeXq9eknSGa8/Ovlwa479S
         F64a1tYOX1kshc9dxhzYUoKc5lH9xt/P7LevHbFfUvx9moGqzav2T5cIDi/fMNCQVXGQ
         5A11ZRRl9T31XU+uuthOlUUPGgo2me8O91qUghRiBq4KMpRwntvHkZhdyHZ5HfL5uB2O
         Dbr/H0tVPzKjWZi1MExiQDKQ4o47HjMkouH/YjMkl/67vLOT/v/wQmHmZJU4eS9bJlza
         0bwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496854; x=1798101654;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
        b=ItE3Qz5ol3WulnYqSYCexd+JYadplPIOW32S4vTtr9nOITSedT1vD4yZDBMkKC4EMe
         gmPEG1Ti1hsQoBQ1+8L73pZ9Ju5TEkSZTknt0KALp+hN1zidX2cKddh6db9zLBprElJ9
         sgjqBpSnY7VD+cL9RIwDHsXy9S0X61PMlthJHjN5+sTjJ25xr5OzEJn1dqEomGgztFME
         UyEWU/xG2apwb1c0E8JgCBkm6KQRZfnHNGZCEKAk0aV5xqg2Iy7AlKDYEz9CO2MG9ttH
         oyyxSVbvmcj+vR987qdCUB/VRp6yWJrpUSsfawhLuffIz/3uBx6UF0s/+G2hwpG65z8v
         b45A==
X-Forwarded-Encrypted: i=1; AL+hErFyx6W29BotroSZO+yKqSHk4kLF60EWvHHVYVmlKCJlURMw17d6T6F6vIljsJJevKdUMmI99UbLARc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFINOzQxVlbJd3tp5g9rOt++WGkQnyDmD6ynNAVBM6MU1GXU6X
	qyTKtAJnvbq9ZT04EllpEwEIDMZ6MWF6tJFK9tCf643Jyok4wANxHWmN
X-Gm-Gg: AZFdTZdi4uojK4s+AEUZX2csJbRocJJ2zqFwQZIV4TxBIOdzhCOZKDRRGNEevKKoI1s
	n6GJcivhpAUcMprOpSyyDvCEWEWOkaDsE88p6S5HkCwUP4JRICRow+TAWwODjEsNLv2qGoBO/hJ
	VbLSUgzup58ZyLqahbXIA82Nv9JFJrdw/10ZOe2WOoL3v/l166xcprCFssxNcFqK3BT+ufqG4Bc
	Wd9IEUP0rN72HKUAMz0ny0LOwvuufSzUSM57huDeICio1d2cz0Csa6jH9SyJuH4/qXacc+x0yMA
	iFl1OV0CJWK3o0htFeDA0ebz9G7Hx/lBVa4CU79XhR7c3TIcIUMhjG6vUnbGZ38CV/gmtLWU16y
	hO2J1qF7DoEz1Y4eU5zhtFhYcQSWD3o4klc/BxdvHbJ6SA1+bnYSHa6IhZilh1p7pwtANgNWWcD
	UoUWXlrsaOBBu718MmgzGVArXWsQ34UhhWFviZUgGmWh7bPRz0q2GZQpS2s7GImnTnoFZO0me5N
	SCOmxqLaoXrYfCrR+nmqQG1maamlHgCrCMaEqHfJIsEjaF5rjePa0ev5z4mwKs6nNB/ctuLZobc
	HTf+55MBme4sbCbKkh6Y22mnYXZpvgHPMKYTG4CT8Tm21ZP6yZukFE22/7U3ttGecV1qI0WydtX
	Q+g==
X-Received: by 2002:a05:600c:a301:b0:4bd:8fa0:17f3 with SMTP id 5b1f17b1804b1-4bd9902323cmr49563015e9.17.1797496853754;
        Thu, 17 Dec 2026 00:40:53 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm10535460f8f.54.2026.12.17.00.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:53 -0800 (PST)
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
Subject: Re: [PATCH v7 4/6] drm: client: add splash client
Date: Thu, 17 Dec 2026 09:40:51 +0100
Message-Id: <20261217084051.4035658-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261116002156.1027726-5-maximpedraza@gmail.com>
References: <20261116002156.1027726-1-maximpedraza@gmail.com> <20261116002156.1027726-5-maximpedraza@gmail.com>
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

Hi Thomas,

before you pick this series up: I found a bug in this patch, and I am
about to send a v8 that fixes it.

If the device is unbound while the firmware request for the BMP is
still pending, drm_splash_client_unregister() waits for fw_done. When
the request fails, the callback queues the work before it completes
fw_done, and the work can run before the second cancel_work_sync().
It then commits the modeset to a device that drm_dev_unplug() is
already tearing down. On virtio-gpu, whose virtqueues are released by
then, a GEM object is left behind and drm_mm_takedown() warns:

  Memory manager not clean during takedown.
  WARNING: drivers/gpu/drm/drm_mm.c:965 at drm_mm_takedown+0x48/0x5c

The fix is small: unregister sets a flag under splash->lock before it
cancels the work, and the work returns early once the flag is set.

v8 also carries the fix for the issue sashiko reported on this patch:
a probe that finds no connectors (an MST hub going away, for example)
leaves the modesets as they were, and the splash set the old mode up
again on a connector that may be gone. The modesets are now switched
off before every probe.

v8 should be out in the next few days, once both fixes have been
through the full test run.

Best regards,
Màxim
