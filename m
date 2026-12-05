Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796498454;
	b=a1HdsWl3nQL4dm2sriZf8NwfrRCrLrIzF9xbjoOGoz2oDFdolrpS5ZrOT3era03cQfLn
	 pnkftKFBm/T4Jam8uTF03gTkAwMqwwtKNInHBcWcQlRJvjofymkmCwsaaf17ai/mRlECU
	 QFswSrtkc6l4Y8xc3LWHZ5sMBj9cXbNtyxbsDrKRf+SFikZUsXYAWXlPZea34zKuqvI5+
	 8UNTPaoyTcvzkeQTo/atDwgXXwDn5sN51Crx7DkrID1lbyl3xAgEyM1HyuNf5u5C8Mhdy
	 4PiMNungxNc+dca9a4UhVIGhGXbe4JZb0D++3lTiAqE6kkeuSaiXhsrG2sobLoGRMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796498454;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=7tqU7Cp1Oy2JFCBFjzL0XqkoqvilQ+hog+PmxzpN4Wc=;
	b=MTFpO0wEvIfAvIcQxW4QuHqEF/dkTIt1KgN/ZlfceA3rWJlBa/zg/xxbxXyZS4kSjve4
	 aZxPVVRhItpmhA6Dr2+I38WAfkBcu284vgE+3X1qsO7LwPAWan4y6ucqC3AanGPvZQ4km
	 ZH2NacVYRLhJsgugWR6sjPnuQ/QVtQUIXI9gA05A1Zd6Iys2Pn3Pz+PeAW9KxX6LbHctW
	 Ifuvktq8ODREminAriKQG8JCSYGUprHJPr7qbC555nHoq+SgBSSeiMmPLwOszx6fzAx9z
	 5DnMJ7fO6lrH/OYXlruXT1JKiYdLPEuOEY6Dgn7b7jKSdT57fDzKbsR88SJC1EiIqsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=A9bkxZXy;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC85606A335
	for <linux-efi@vger.kernel.org>; Sat,  5 Dec 2026 19:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC85606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=A9bkxZXy
DKIM2-Signature:  i=1; m=1; t=1796498452;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWVmaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:mi/x0HvEzBAmtT22zp6fsQazWVzg
   K1pAkti9s0P0Oi1TMHGbP/m0WFYRp/XrVrjtwGC/yS60UHvi4TGjO4HPWA7sgEYaQNb8GuYSYtj
   MsREhqaw32Zv2EXsVATZuNyiljGhSLTzOyP+0cxhzGrxdS5EEw+tU8tc3/jKiEc+OS/SWfPi6UG
   sryO4fK2mf1T4pEkDjnbgm13V6J9UHjUTRdz8mNqyyu5w6eWb+Bs6yIWYs+QHzIQ6VOsJ51JrFy
   E1Iuln8zHgMnrPuu7C9HUytDWXZT//1ql4U667eC2fQYXB8FA0tbLpRqZ3/rwmuqz9V6kET96Ou
   5uADCWms+Kdc8A==;
Message-Instance:  m=1;
 h=sha256:
   1Jqbqc44poWMkLsUcK1BnwKPb8ObPIsUYr4rDUbfWIw=:
   NQkMs4dR75X11dVHBIivmFIjWPFbtEmiZnKurBGJDRw=,
  sha512:
   fvt3CBPpOwY/jYseSYKY+6nByFxpWn25lIdaK/vG/uPjpoD7CKGjTrFjrOzSbwgfv6awUhtzYvXAESvBiHZ74w==:
   cUCWUuO1Cy2PundGB+OhZqO3Ff51QUtmsG8KgBNSXexpk/SeUMTZ2zxRlHpT4qIbbIGEZ18NQP4hSgvF+bddqg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796498432; x=1797103232; i=markus.elfring@web.de;
	bh=7tqU7Cp1Oy2JFCBFjzL0XqkoqvilQ+hog+PmxzpN4Wc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=A9bkxZXyvU2QelAvGRIdajOxACqjPyRVE3Mf4aoGyFifM2No0hQD1u6BIhmKIEiJ
	 QFtcc7TL69p1EEu0iwYVXGM3ieOaIL+JsX8aGC8pCHkQVK8LwFEp94i5nSoE4UwzX
	 YkrN8BhgmRA6fgws9eVaW7C7aw009EcvdxwURoATYijnTLBZSeGffN/r/aW85Xmoe
	 OUjmcDF741xE7DJRBNWG3Uz4EfkVtyAvBlz07lI9TLcsPOOmpeSbLpn+MWL2++/2f
	 Q2nUSO/Dxesrje9wdPV2saGEUhrx3kvs70F7Ww8iRovdrEqJ1Ygy+iU+XM/LWYxDU
	 gHXA6wwRzpXcuoME9Q==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MjxiW-1yKEPH3uem-00e2tg; Sat, 05
 Dec 2026 20:20:31 +0100
Message-ID: <b69a81ba-96f4-40d6-8715-c493bc94e350@web.de>
Date: Sat, 5 Dec 2026 20:20:15 +0100
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: =?UTF-8?Q?Jo=C3=A3o_Guilherme_da_Silva_Freitas_Lima?=
 <joaoanandalima@gmail.com>, linux-efi@vger.kernel.org,
 Ard Biesheuvel <ardb@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261205184743.1195-1-joaoanandalima@gmail.com>
Subject: Re: [PATCH] efi: fix memory leak in efi_mem_reserve_iomem()
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261205184743.1195-1-joaoanandalima@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:h2T59KiankBlM6UTMW5mJr5Ur/CeEI9aaC76s35RpFpMddp8d3Z
 WY3soiY0OX7Gr9ZRowGF7aAoyTk889sSL2rV3dHlnReHT/Kz0Wzijqwo8cumTBpOaqg9/Qi
 Ikw77tukDOJH5WwEZA0AqkqDFBI894JZ1nUIXGTV+2X4T7Cd/Lmm0MEboL0VB+LotpWd5R5
 tmuKhkIFgRvvCI8CRqQSA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:0bn1yPiMb3Q=;aIKjkYfzV1fDW/Mhh9tH31tShYk
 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

> Hi efi subsystem,
>=20
> I reading the code of efi.c and, is noted a small memory leak:
>=20
> In this line:
>=20
> 	ret =3D parent ? request_resource(parent, res) : 0;
>=20
> If ret =3D=3D 0, is success. But, if not is 0 (ret !=3D 0) ?	This patch =
added a verification=20
> to this case, removing res for evits a memory leak and return the ret.

Please refine such a change description.
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n94

How do you think about to add any tags (like =E2=80=9CFixes=E2=80=9D and =
=E2=80=9CCc=E2=80=9D) accordingly?
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/submitting-patches.rst?h=3Dv7.4-rc5#n145
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/stable-kernel-rules.rst?h=3Dv7.4-rc5#n34


=E2=80=A6
+++ b/drivers/firmware/efi/efi.c
=E2=80=A6
> @@ -1113,6 +1113,11 @@ static int efi_mem_reserve_iomem(phys_addr_t addr=
, u64 size)
>  	parent =3D request_resource_conflict(&iomem_resource, res);
>  	ret =3D parent ? request_resource(parent, res) : 0;
> =20
> +	if (ret) {
=E2=80=A6

I suggest to omit a blank line at this source code place.

Regards,
Markus
