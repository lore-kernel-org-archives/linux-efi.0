Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652676;
	b=QNrn3nF8q9L3rix7TRWzSE0uKTu1iEAAeWImCsFhILG4jL4CPzn39TbkD0QdIREkwt4v
	 Uk3RIK9temUlUym0OEy+BPNr0wedje2SOkKPtknlaPdT1ObIqq+oZ3RKuYS3MCJew47h5
	 eSZRMtLIPjQQJqcg1eedyN0xkAnlrnizWk81Qd/Bz0iMNQ5n7bOd2Wlh3S9VmZgvC45pF
	 gdPUcuZd+ASlUfPecu3Ibk0DUSAbR7fV7nTmobceWNXjE/pfcivvRnbKyFjIcFSPVIEs6
	 Yoi7s/pmm1lQ2XWRg0C8KIFykqsKY5AQS/78OyTY2aRxwbO8+I3aEs0AOpPgC9Efodg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=V6U/CG6MnH13onFll1fcSAqmHE5FzpUxjQyj1UEvBuc=;
	b=q+qFdxNI8TFkjc8Bvxl/lQQnJa4Lnqzt88R4VeHGosN1HIkEISLn5ar/ywTWe0y10skZ
	 3QIkTYfR/rEPhHWGkJEG4XmjEk0jsnsN5rXZoqWSppfq/Em7WcDdx9DLPD0fEBWIVlNtQ
	 2tOFQJft5pht+mpQtOZiRUqqLj1/YgSMtkkqWcvof/k1+XNYip2qhtu9lBzEJMp+b414O
	 jxiY3bEs/ETGdbyGwxgGYQZZ6aTRQWJv10BlriV5sZBqi48UXDbQqiISVXTQ6Axoh3269
	 z35ph92XcXztYak5zg3I/G99GYn6IfFjp+XgaH5LpxygMZOs9opQE2ouK98Baf09Oew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lbFUeBj7;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE8E606A32F
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 14:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE8E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lbFUeBj7
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2040483f8f.0
        for <linux-efi@vger.kernel.org>; Mon, 07 Dec 2026 06:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796652673; x=1797257473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6U/CG6MnH13onFll1fcSAqmHE5FzpUxjQyj1UEvBuc=;
        b=lbFUeBj7hy74ynyQ2n1TT5LLjd521eFQgkay7P1rF3X7uupdPUz/LYSTIFU/+B1Tq1
         1Ze1bZoo2wu1HNmvW9CoAvLs+OYWe3lkt4yrsEg3db/vz76ThUgwJtdmibs2fdk4L91b
         qNTYVi18QS3GosMaUbl7kAjbSAwi/czkUygDP71RdfxOEnHZk9djtQ8HTDipOwN5CcUa
         nqvwJd8bpjqSenZogppKeNRxeETaAFKkRiMNByrxVNdQeUlJ9kRH8q7bDpnAb5ilaYNb
         I53hw2PG88KXKHufo/eR6J/yTjyGvVal1+7I8pJLqAvgAmVHIh72fgL4zdGlNMXsxXlM
         h5NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652673; x=1797257473;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V6U/CG6MnH13onFll1fcSAqmHE5FzpUxjQyj1UEvBuc=;
        b=XqAiDcxcYByC9IeijEhS9V5O3EAmW648WHtxfNUmqrm1v4yiGxy9dqvLi6OIHtduye
         melVXkqU71wBHkcdFWo34MtJwcCYTLzH3Z8uCf7+oALUEnnAHjssIq/c3M1fk8U0yJgA
         s4E+Vdx1Ys4wpVZ2yHOvfldfjQMhgs+OwGeQ5dvAyn8R9+gv7QO1BBDxyBFtHOpq90x6
         NEIE5UKeUHy3ClBFBddigbLzlTyBZyjJsOK01zOdzKi6o5t0IvLrUzHyiG4j3sxHEHA/
         GwlmdI4g56bFVKsvxwmt7vkY8/g1H67t8eknhvQd77Js5f88PdImmP1GdwkFrJNfRmro
         8ViQ==
X-Forwarded-Encrypted: i=1; AL+hErHkzBJHi86Yswou+DH13QDPfgJ/vMlKJDk5YkvTOWkS25ulMex0MvS2pjkO6wm/N/K9Z0SO+eM4HYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9CRA4nBL3hI5v89o47gMFdX4FAy87QrhZ2IOVAr1UCzHemHsO
	F6T6wSgkqnhjuSgkhWs2URTZzxfiEv2zA+YFsGsInTsxnAswVoNaxFhEfVzEmsCEE/0=
X-Gm-Gg: AZFdTZcHcugfwshyzKwJFn2OIgc/no/0DMyN+PiwWD6lEbR/Gugnc6sWl6iMpGw0Zzk
	tEGecCbT01lGgoOklcYvhDELqP6ZqxXkmYOIwTACT9fO904bA1WvY6Diqy/ecvBptyMpUD8TzGu
	yPogztSLo2yZH4bHKCEKtTnF64uki5BM/TlC0ChDYoudqLfrPucszcKjSEatBkqb28PRYW1C9ep
	frcaqNIsqus+wxVal9d3pqy2ch3pTavbPUNUuaCUQVuq69oORL7a+iwT4KzolfJ/K1OdsbmLa6w
	lwqImwRItwTgbUhxxpfbP7wnKrYmlAQe6g1P1G0lexavJzax+1WtYa5dzFmcCC36Xt/WF68Ha+3
	5y3u1wXSKs+JXMy4RBFbRmGamDkgZaJweNZ1gMH/8WKecGMfhcAhoRc9nW11ltj0tRF2XsJRay9
	2uA7oeVaKwba3Kv1taVrND2v0U3PoCjVxIuGVkRp51PcAZ5eRb/czSV4CwF+V1jyt+W/GjXMoVz
	c4IDFI4VHrELuPkY2H8NEAfCRU3EIbLNDU/DK4lwtbQ6BUHMrKSPpxZak06lkioqBmRDtDvsx99
	PH+vzppgpv8ZlZdle/7Gls7wVCjRA9Q+WDMsIlg5ju3esRF3SCbSMtrOsUVNEOWt3osiQTRLOYs
	=
X-Received: by 2002:a05:6000:455c:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4d1e2b07911mr15132204f8f.4.1796652673443;
        Mon, 07 Dec 2026 06:11:13 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d174d08d42sm23527884f8f.55.2026.12.07.06.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:11:12 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	linux-efi@vger.kernel.org
Subject: [PATCH] efi: efi_embedded_fw.h: Don't include <linux/mod_devicetable.h>
Date: Mon,  7 Dec 2026 15:11:05 +0100
Message-ID: <20261207141105.707421-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2028; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=aEr1iMhTBb/zL6INjyRiHLWnulDNiQViGsX9mZad/0A=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFr55LJm1lrQnc2+Fyn8l1yKW80PQcJ7YPIFFU TRxDBK3u5GJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxa+eQAKCRCPgPtYfRL+ TtTiB/4toVFaQrHx0y+CrmESxBAXiHlRh6HLNRIwB2nrU3yrcohZM/Hlz65w3bPggCTb6t3yj7b qPzNw9xzdnKopDgQODSEjwstekel1LyzTG9s2+6AiHVqwfZeLL0Yt1zRYaO2qdB4Ecd7RQ6Z7QF F4Ul3ieJWKoeTSIzVem6vm5m5JKNRkbpl1lvRs5T2PbDhTLQfsUDp0xApqefHHfiEIidrG4v3kt Ff4ehQwW0GeoWn9Gn10Ke5FOi+ux/y0rE2Gp6q+MyRNRxf7KVsf9hOgJinI8olbjPy0nyXJK5Lf sHNiJxVGJ/5sj4weRFRWCt6fviIOweCcaSDZXplEdYV4bjU7
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: quoted-printable

The consumers of <linux/efi_embedded_fw.h> get a definition of all
*_device_id structures via <linux/mod_devicetable.h> despite only
needing dmi_system_id:

	$ grep -Eho "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliar=
y_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|c=
ss_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_dev=
ice_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_dev=
ice_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|=
ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id=
|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_de=
vice_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_devic=
e_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_devi=
ce_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_=
id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_=
device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|=
zorro_device_id|cpu_feature)\>" include/linux/efi_embedded_fw.h $(git grep =
-l efi_embedded_fw.h) | sort | uniq -c
	      9 dmi_system_id

So replace the include of <linux/mod_devicetable.h> by just
<linux/device-id/dmi.h> which is a cheaper way to get dmi_system_id and
gets us one step closer to remove <linux/mod_devicetable.h>

Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
---
 include/linux/efi_embedded_fw.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/efi_embedded_fw.h b/include/linux/efi_embedded_f=
w.h
index a97a12bb2c9e..fb1f4b066e1e 100644
--- a/include/linux/efi_embedded_fw.h
+++ b/include/linux/efi_embedded_fw.h
@@ -3,7 +3,7 @@
 #define _LINUX_EFI_EMBEDDED_FW_H
=20
 #include <linux/list.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/dmi.h>
=20
 #define EFI_EMBEDDED_FW_PREFIX_LEN		8
=20

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
--=20
2.47.3

