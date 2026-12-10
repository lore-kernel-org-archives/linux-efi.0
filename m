Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924495;
	b=cp84XhthQXiAWmrtBnLOx9UOjqffBJc5GgYLnFhFs4sYxM9ihsjFUyBiMRadyBHWs4cr
	 VINBexPgqUMzI4XwgfMqkL2QYFGOKBB1jymmUiWJyOsY2ERibm/ihH7MYtL0U/+IlJUTO
	 aNbpEZ4cq+VFh6fAuJ3Hj4t7eEj/5CgyKLxXqzxm3/tdWsKX4T5MLWybBF2vKf9Fgzzjq
	 pdYkmyfVxtY5LA+d+p3PbYVPLNy875z8j3FhECshvJShV/JLxFV3u9PUrPDL9yV7Ph645
	 /1P75FUq3eGOzE1o02ZSohoyZqPxfLC0fld8T+eeupg4GZmjTja/0A+dOYtmbkcJLaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924495;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=85CqGfxAOIldIw2SCn1HiM4jARNnW6QGx7htk8G6dsQ=;
	b=ebwkte7u6q0OBGXFFMlz+19+Ek4SWMCTXjoN6+3X8IFAPMFnZ1nzY1wJ26vsONeENuYh
	 prjeFWGj9xgJ2+61A2AW0XbwwT4LkrbiC/TFjfMAtsVvGRHQusX0xomfYbqrvGtRd8FFV
	 sIdYf0MzKt5Zf4ASd79gaf/BRWHGdiOfCyFQ+dF0bhnpW/h/LyWb+gj2wyt8s6bwhf6B/
	 00CpP/0GfMx5/HFPqenSnIkOELxNmZPwa/dEo6k8j7UDAgUHwTNfqpKO+S7ildQC+EW7t
	 KOYIy6Cq177qq+yMRvSduBwSjgJ8C8kw8+afzLpfUzF0F1OCKCyY4Ab84DGyQoakUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=Ojnn3E+J;
	arc=none smtp.remote-ip=93.77.172.4
Received: from forwardcorp1e.mail.yandex.net (forwardcorp1e.mail.yandex.net [93.77.172.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8E4606A68D;
	Thu, 10 Dec 2026 17:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8E4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=Ojnn3E+J
Received: from mail-nwsmtp-smtp-corp-main-66 (mail-nwsmtp-smtp-corp-main-66.yp-c.yandex.net)
	by forwardcorp1e.mail.yandex.net (postfix) with ESMTPS id B288A1000D2;
	Thu, 10 Dec 2026 20:41:23 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-66 with ESMTPSA id JfXLnW1Xva60-X4UUf010;
	Thu, 10 Dec 2026 20:41:22 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1796924482;
	bh=85CqGfxAOIldIw2SCn1HiM4jARNnW6QGx7htk8G6dsQ=;
	h=Cc:To:Message-Id:Date:Subject:From;
	b=Ojnn3E+Jhc6bYWTmVJUO6ZqGSvxo0IsO9DmwHJ0Bx22wX/an8PY/unsd9wKSPN45n
	 Wb6/jA3Umgejme33Ru3VPV++o0SaOg2UdbzybGjXOUOyzywKItgXbUQLfg6QjwEKXt
	 8vs8cVJhxPawLTpbFQlutoaX9GlQGIn4bN3KUUW0=
Authentication-Results: mail-nwsmtp-smtp-corp-main-66; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: [PATCH v3 0/3] Implement handoff for EFI earlycon
Date: Thu, 10 Dec 2026 20:41:09 +0300
Message-Id: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOwQ6CMAwG4FcxO1uzjUHEk+9hPIytyowOs8ECI
 by7HR5MNB56+NP2a2cWMTiM7LCZWcDkous8hWK7YabV/orgLGUmuayEkCXgxQHqcJ9M56EUxqo
 GFe5twWjlGag9rtzp/M5xaG5o+mzkidbFvgvTei+JPPeHTgI4qFobabhWBW+Ok/YWR+hRP3ZhY
 NlP8iNIwb8ESUJtq4p+xJLqR1iW5QVx4rnhAQEAAA==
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

Patch 2 moves aperture ackquisition in efifb and simplefb before
mapping the framebuffer. Also it moves resource size checks before
aperture ackquisition in simpledrm.

Finally, patch 3 implements "handoff" option for efifb, and wires
conditional EFI earlycon unregistration to
devm_aperture_acquire_for_platform_device(),
aperture_remove_conflicting_devices() and
aperture_remove_conflicting_pci_devices().

Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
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
Mikhail Rudenko (3):
      efi: earlycon: unmap framebuffer when the console is unregistered
      video: acquire firmware framebuffer apertures before mapping
      video: aperture: hand off EFI earlycon on aperture ackquisition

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

