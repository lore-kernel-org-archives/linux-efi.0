Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258952;
	b=iwULwPpujSBpVLuDU2/kNRjgbIBfElUftfFa3mKp7Woy/UWmxLoFHhoYhbf1Wu9TWw59
	 dmcuaPgLeYfQOOXHHEMk+LtK4XWW5TwSLK/6TsKNXGFZHzxfjiosVsUiS09xwjWnwFy97
	 DeAMS6UqTtwaM5li0MWoRFQqPIsZfpOP9HXlwBYr0gHoswu9Y/hGkT9yJLbYYQdvfr1JR
	 yMGDboHczh+skxBqZMrGzdaES59K4spNEp6PCFyi9sY1+0a55tTHVTz5rAbkZjqFC66ij
	 axb/tEfrznWGsKTJet02lv4lI19wx07NQDzJMP/LgX2hSSNwFv60ZVyF4RKT7aZSoiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258952;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=iT7iYaafyE7elR/mUrkv2bMdfa5Hc1QPBRFWflOhwpw=;
	b=AQ+iDYNhX+4aF2pP0VQ56TK3IKGmjM37cpFP9EOeb8jY86mRZc+Tk2Lorb8kVbIz2Gxg
	 YU2kXK1I6H1rP3WdxgfeSeRMe+F0eEDifdGebdE08g+HVbkv0lmzoyhQndBS5CIQxtd4C
	 kIHb4SWbJdPyE9drdDHC580caOzR3QOykmXS6qXMHr0kVxGELolHWN9/XeGc66CTfRHpc
	 AeldHJ5brvp4ElMe6agBvsy1VmEca7hDSgf8LvOASduJRS/FzVlHiKWiSstTagZTp853D
	 QjdRQb58UvMVtGOFjqzkRt4F2cLCiyLjxjk3s8OHU40ET4APw4h/9mZWWfddG4PeJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=ShAp9THh;
	arc=none smtp.remote-ip=178.154.239.207
Received: from forwardcorp2d.mail.yandex.net (forwardcorp2d.mail.yandex.net [178.154.239.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91148606A31D;
	Mon, 14 Dec 2026 14:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91148606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=ShAp9THh
Received: from mail-nwsmtp-smtp-corp-main-68 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
	by forwardcorp2d.mail.yandex.net (postfix) with ESMTPS id CF586806DF;
	Mon, 14 Dec 2026 17:35:46 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id hZYi4M1aca60-ZfgXnhwi;
	Mon, 14 Dec 2026 17:35:46 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1797258946;
	bh=iT7iYaafyE7elR/mUrkv2bMdfa5Hc1QPBRFWflOhwpw=;
	h=Cc:To:Message-Id:Date:Subject:From;
	b=ShAp9THhwsugl/RLPZoe6ujWE8R3e3vB6tF3YQUz4SE/NLxwqo0bymQ5nAqitth7f
	 Xd9PmHgs9tx0ZegvbtaS7O7Suui6OD4cQiWMIJZ+fIFZlk1fehkLhZe3FjZ/jvaWH8
	 rv/Z5xrG6mNHRofbn6g8zFvs0JIIc98Amh1Po4lM=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: [PATCH v4 0/4] Implement handoff for EFI earlycon
Date: Mon, 14 Dec 2026 17:34:11 +0300
Message-Id: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33OzQ7CIAwH8FdZOIuBAtN58j2MBwbVYXQzsC1bl
 r27MA8mfh16+Kftr51IQO8wkF02EY+9C66pY5CrjJhK12ekzsZMgEHOOSiKJ0dR++tompoqbqw
 sUeLWChJX7j62h4U7HJ85dOUFTZuMNFG50DZ+XO71PM39oHtOGZWFNmCYloKV+1HXFgfaor6tf
 UeS38NLAM7eBIhCYfM8/ogq1ldB/BNEFDjkWkhQkm/MhzDP8wNsqA8pQwEAAA==
X-Change-ID: 20261125-efi-earlycon-51cd4be4e8d3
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

This small series aims at making EFI earlycon a better debugging
tool. Currently, when earlycon=efifb us requested, there are two
options. (1) By default, earlycon is unregistered as soon as real
console comes up, before devices init. Sometimes, "real" device is VT
with dummycon, resulting in no console output untile framebuffer/drm
console takes over. (2) When keep_bootcon option is used, earlycon
never unregisters. This solves the issue of (1), but results in
display corruption when both EFI earlycon and framebuffer/drm drivers
write to the same aperture.

The approach here is to take the best from (1) and (2): EFI earlycon
unregisters exactly when the frambuffer/drm driver claims
aperture. This new behavior is gated with 'earlycon=efifb,handoff'
option, so the default case does not change.

Patch 1 aligns EFI earlycon framebuffer unmapping time with actual
console unregistration.

Patch 2 moves aperture acquisition in efifb and simplefb before
mapping the framebuffer.

Patch 3 moves resource size checks before aperture acquisition in
simpledrm.

Finally, patch 4 implements "handoff" option for efifb, and wires
conditional EFI earlycon unregistration to devm_aperture_acquire_for_platform_device(),
aperture_remove_conflicting_devices() and aperture_remove_conflicting_pci_devices().

Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
Changes in v4:
- fix typos in Patch 3 commit message
- split the simpledrm change out of patch 2 into a separate patch
- Link to v3: https://patch.msgid.link/20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru

Changes in v3:
- make config EFI_EARLYCON select APERTURE_HELPERS
- rebase onto EFI tree
- Link to v2: https://patch.msgid.link/20261210-efi-earlycon-v2-0-9d66cd4e5d4e@yandex-team.ru

Changes in v2:
- do not set earlycon_console=NULL in efi_earlycon_exit()
- remove now unneeded READ_ONCE/WRITE_ONCE
- adjust Patch 1 description
- Link to v1: https://patch.msgid.link/20261125-efi-earlycon-v1-0-49ac2c0a430b@yandex-team.ru

---
Mikhail Rudenko (4):
      efi: earlycon: unmap framebuffer when the console is unregistered
      fbdev: acquire firmware framebuffer apertures before mapping
      drm/simpledrm: validate framebuffer size before acquiring aperture
      video: aperture: hand off EFI earlycon on aperture acquisition

 Documentation/admin-guide/kernel-parameters.txt |  5 ++-
 drivers/firmware/efi/Kconfig                    |  1 +
 drivers/firmware/efi/earlycon.c                 | 45 +++++++++++++++++++++----
 drivers/gpu/drm/sysfb/simpledrm.c               | 28 +++++++--------
 drivers/video/aperture.c                        | 13 ++++++-
 drivers/video/fbdev/efifb.c                     | 12 ++++---
 drivers/video/fbdev/simplefb.c                  | 11 +++---
 include/linux/efi.h                             |  7 ++++
 8 files changed, 90 insertions(+), 32 deletions(-)
---
base-commit: 3761befb80e3ddb736357aee306e09410a97faef
change-id: 20261125-efi-earlycon-51cd4be4e8d3

Best regards,
--  
Mikhail Rudenko <xyzzy@yandex-team.ru>

