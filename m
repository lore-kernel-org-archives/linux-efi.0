Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591134;
	b=R6XCNLNySwnDn0QICVacp7gszL/Uicy0dOuvWunylz6FFM8HKDPDDcuCS6zeRdvOZGye
	 CB7D6Llo0ItPgwBkcmMNCyRgeZl/baWHPs3YMB6CJGzcPdyX+PuPugfXSKactLPLAsBLj
	 438AnZZkBf8ae8iT7oiuPYUddbT5zIBwZCGhTiDXPQWyKmSZfrm8hoLAEArejaiBDxL7R
	 fSTyl3NxJVukv+G+49oXjCHOF+gOsQUpiZffLJvyKV5zfKhtwRV5fAdqZdcIN06JjXjNw
	 dXB8RuZuKsVTw4NWSsQxvG7KRre7OM2J5NZ6fpKih/dET+zmHJVwckbxTj+xLBVuhSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
	b=ObcVK7qe6Cmqh3+8mHFkuJ56HkBviBQQZz58ZbouHeIqccm6nuSXvinymDhcAEMLp8ye
	 XuHpFzYs+9zJqJV/EeBRKv9sN20zMqjaYXx6OpzEZEbfc9N378OiirsCuFeiuM9EmDH/Y
	 ZvdMrkkadQLk8tx4/+GWsuPuEKlN5mX1k+IqTtf65X9gqDHar1xkwZvqcvcXwYnaol4Vc
	 7hfurffAUuWbi4a3fypYwr3DeFnBKY65jXbocb0FK0QmIndL5QwqJBgvoU4epQiRjcguj
	 BeZZkhRCPDohyshPU2qkp7W171/v53q8hflpIkaQHE01rZuyXL5f2VNGJ8zpCP/72IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDBLBnm;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDE4606A6A3
	for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 10:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDE4606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDBLBnm
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so9283235e9.1
        for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 02:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591133; x=1798195933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
        b=fmDBLBnmNONyhRjNeiBVoi2bTz58BytpSlm/ph+mfMpxd+ajrVwMHIC8cX1Yj5qH3T
         4zdi34qmE587A5TjQMNZH3qNX2eKPYRDqvXgtWuDtLavaV7IOa3exWMFC+qGUqNILWfk
         N8td9ouoFfOMyfpI3fUQ0UwYQZ9CLrJvrpBTCLTWusUCzFPD+3jZHU+cUU2SxKY0UbB/
         JP537hN5DWF8X6Vj9M7kMKklIGYyYfC+c1l+2wjAHgeKOjP9bSDNkOAI6Z6y7gD9yauX
         dJvXkNMU173d6ISPupY2/uc4YXLmyBjIslXjDmSYCX/8Wwxf9zlGfZfeKaTxd/wetXCS
         8nLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591133; x=1798195933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
        b=fXvTOsckReLuNKIMLp/OVU2/pJ8NKFvub8GZlymKC01EGKT/6lhJlsntPmvZ/bTpDY
         YCsy+ODwskB6adBZPNTcfKz/hynffZppgyB7xQa98SSsnOWrbqIm8AALw5knIOociXtq
         x3RctJt08oBqDdWF0x/H8pAIM3pjPIQwrc7W1IzIl9+9LP60xFyS/xhYEenVjExNUEQd
         txXeUhzZroOrfBktQCm70fLyvhm/R9ExONikMnUZ3SnImH5xD8pefmE5e0PtjewfUleA
         wGZqZ+Y1Y0zEbAQSFc8zKOMXtXP0sZf6YmnPo3AF5U/rCh023HaDw78BsWemXEcsL6OR
         5qmA==
X-Forwarded-Encrypted: i=1; AL+hErFfOu+JMbh5xe/dpxXEK/2fUHCypUF8qiafPJW/Mv7cBHxLoYI+5nlY+s0pvMmrK1QtRwRnb5x9zk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXI/CRe3xUkceG2Kv98y/ll62JsPd/MZrtAd4PJcRlhJGOGUHJ
	L/xHZYlSJanDD97iTUBRcF+VsBaIFhVS+tFGc/okbyuQG+BdlloTMLL4
X-Gm-Gg: AZFdTZcaZldF73XS32SnGa+Ka9rviYXBtBcgbzuAekNhMdYetdgy+zubvX/XHUiRoNV
	j0vnkb+fyY7CZF7O0+neEUXqDEgiQCfm8rRiP1vjy8ke+i1vLDZUWegrbbchs8YhDOedF932buO
	ERxwGaU1fdTECVklIOW7h6ScHLGeU1NznGm1w1H0PCyGqIlwJPOCu8pP7dzHrM1BTPOMqZjd95c
	CpaImaZRdYAXxw1mZehR/HEIaykAg5qBKhnRVUPtG1zbx579bhFMhnx/Pp+9hr2mZQzIjHfIUA/
	Gf4266GPZ6xRvSQHGSlkfe0CvkqoHXU5QMHWuHbOKpOv5xrVs7DbwJ5PGR5ZFX+gt6jecFv1oXm
	fDMC6goFzXhBOHlMAUwf6g5CPFoFFFFXR84sPvkCMcUMGRE4qJtE7PQkYVBl6l8MG4aCXouKp1I
	9b6sY1NJ8jUIpSjMTIkmAf9FkpIEJIQsndRijxoRfmrYie+P/oHj01g5AEuqzq3crj9pVIdQBBk
	X2g9/nsLNoOpnRU7Wc4qiAXILgauPSLVq0cUDzsuhdRtkY7Kz0UUZNbvdrZLVXVtxp6oGmeOaFB
	WGqHjwIt6AWFetvhoKadGjGDfC6SH+jBcLPv57t7zD77X5ux9fJ8WGs/2a5epVaOGEgwLgihiKn
	hOw==
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr25207265e9.26.1797591132725;
        Fri, 18 Dec 2026 02:52:12 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:12 -0800 (PST)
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
Subject: [PATCH v8 5/6] drm: docs: remove bootsplash from TODO
Date: Fri, 18 Dec 2026 11:51:59 +0100
Message-Id: <20261218105200.1179158-6-maximpedraza@gmail.com>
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

From: Francesco Valla <francesco@valla.it>

Now that a splash client exists, remove the bootsplash task from the
TODO list for the DRM subsystem.

Signed-off-by: Francesco Valla <francesco@valla.it>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 Documentation/gpu/todo.rst | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/Documentation/gpu/todo.rst b/Documentation/gpu/todo.rst
index e6d36f8da086..5e987e18bfcd 100644
--- a/Documentation/gpu/todo.rst
+++ b/Documentation/gpu/todo.rst
@@ -756,23 +756,6 @@ See drivers/gpu/drm/amd/display/TODO for tasks.
 
 Contact: Harry Wentland, Alex Deucher
 
-Bootsplash
-==========
-
-There is support in place now for writing internal DRM clients making it
-possible to pick up the bootsplash work that was rejected because it was written
-for fbdev.
-
-- [v6,8/8] drm/client: Hack: Add bootsplash example
-  https://patchwork.freedesktop.org/patch/306579/
-
-- [RFC PATCH v2 00/13] Kernel based bootsplash
-  https://lore.kernel.org/r/20171213194755.3409-1-mstaudt@suse.de
-
-Contact: Sam Ravnborg
-
-Level: Advanced
-
 Brightness handling on devices with multiple internal panels
 ============================================================
 
-- 
2.39.5

