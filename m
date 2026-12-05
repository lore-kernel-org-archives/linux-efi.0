Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468047;
	b=l+29y+vvxTWogBOo6RJ/kxpB7vgvvgdRE4ctquEX4QE62Ib0V5LGaoyv6lt+bNPI8R+f
	 8++/nwrnyCwqZdhDkJlbt5AZssraqHOWNn23hzj2DoY25iMImxgQkBxUFu0JQRLs4Y5+0
	 V2eM+/AfDlm3f+kmx4UroAwsbj0gmut4gXTD4P5N2ob1018+HJhoykdY4Yj4gaHz/FQ3E
	 9nrYANSL2NSoFDmeN6NzcMu38anM4Ncg4y1cskTpQ1SGxuykffHNFvgYGTpFXVhs51Zn/
	 1+/OHBDJzmEoWRdSbbP+vrWPPIKuEI6jusYyVQ9u5lZyq95zxa2fh0owl6e5v+UfdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468047;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9mrUzeu9MjuiAibthEcfTY1RF7gCYsjw86IDbwivFzs=;
	b=USyldAZ+EM6Or+giLC4i47OHj7jE2jQ/jUDpKs9625bP+CblYxMyBfdjRyuC6sVLIev0
	 ofSn1l/+I4ZT2cl9vc+I0L0ewy2hVlZEP+Kw17orZdbnM81/m9oerjqfqVdeZNHXazM1Z
	 tIImj6OWcOxy3XRrvOSgnDf3c67hq72+aJpfCeTm8RxdE3zwmD6/FFsRV4WMX86coLuAS
	 f7v/Tka2JxHTTgb4MeypvNqE6cjiP329KWcgLOMYFbZXfE8GgVWbmXsHvXq2Idirau+iq
	 4puOzeMDJWxM4OnWxrpwKjO9sUXguAjus99E7dbotBc/PN1r/hFQkwOKLGrx5NWSd+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQR8rKsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DACD606A333
	for <linux-efi@vger.kernel.org>; Sat,  5 Dec 2026 10:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQR8rKsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4351F00936;
	Sat,  5 Dec 2026 10:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468046;
	bh=9mrUzeu9MjuiAibthEcfTY1RF7gCYsjw86IDbwivFzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TQR8rKsHtdi+3MuxLZML2deltiRvCkC4UiAdydPNeJ2FCCH4Ei2V0vojj66cA7Y/j
	 JPqL+uqhg+T63uhYF4ZInlXk+UQ9D8hTVUdF5rS81byc+tjDci0dcbxLzBWz5qPdzQ
	 60U3z7XCdzxCGSOb3s/ZoN9BFu0/z5okwHnAn0tBrdjBajJpQ7UvyRhR/Gt7CRHMRt
	 Thb+GhQ3tGxQfXSjzLrH3/HsjEzsIgazrQ/zVsQlyOgGnDNOOAdLW1i2W5eWxLz496
	 7zIId5zMou8RhuyO+GJS+LhgvtbQg8kt+XN7NZT7lxBs44VDDFhaYI8RXMaAxqiKPb
	 QDa+800uJEJSw==
Message-ID: <sashiko-outbox-251420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] Documentation: kernel-parameters: memmap= and mem=
 in confidential guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pankaj Gupta" <pankaj.gupta@amd.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, rdunlap@infradead.org
Cc: "Arnd Bergmann" <arnd@arndb.de>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>, "Marco
 Elver" <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>, "Tom Lendacky" <thomas.lendacky@amd.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Kiryl Shutsemau" <kas@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Mike Rapoport" <rppt@kernel.org>, linux-mm@kvack.org, linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com, "Ethan
 Nelson-Moore" <enelsonmoore@gmail.com>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Dave
 Hansen" <dave.hansen@intel.com>
In-Reply-To: <20261204105341.252273-1-pankaj.gupta@amd.com>
References: <20261204105341.252273-1-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 10:54:05 +0000
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Documentation: commit subject mentions confidential guests
  absent from diff
--

commit c9b04631d07b7053a68487570241454cb5647352
Author: Pankaj Gupta <pankaj.gupta@amd.com>

Documentation: kernel-parameters: memmap=3D and mem=3D in confidential gues=
ts

This commit adds warnings to the mem=3D and memmap=3D entries in
Documentation/admin-guide/kernel-parameters.txt stating that these options
can and will break things.

Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@inte=
l.com/

> Documentation: kernel-parameters: memmap=3D and mem=3D in confidential gu=
ests

[Severity: Low]
Should the subject line be updated to match the generalized warnings in
the diff?

The added notes under mem=3D and memmap=3D apply broadly across architectur=
es
and no longer mention confidential guests.  Updating the subject while
keeping the confidential-guest background in the commit body would keep
the shortlog accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204105341.2522=
73-1-pankaj.gupta@amd.com?part=3D1
