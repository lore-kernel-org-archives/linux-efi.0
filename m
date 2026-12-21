Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893378;
	b=XvRHuBJr5YTkXuamuk/idxdVOPHLaq1453JaOeCyY4vo1B7Phquik6Vano8EaXyeHy9A
	 ohg/XCkHv2oMYol1G8h5yLhIsDketz54t9BnnAFbl0ooJzrB7Fn6uZvO9sj1UuL3ddBHr
	 Y0tMa4nXXdlgXpObBGeI5v9/R9Rwi1CTwoEvogzyUi8R9SW2R9Tzeomzss+cLTTFkcSXX
	 2ZwMEwdGyiR6VbuRnIPRmetnThxahqXu9pjHDXZ0SHJYru80gfys8Siu0U62SgHqt3WiJ
	 ayBeN/uAqCxgcvrR8R176yfu5Hc0imxpSbtQLYnbIuGKByCQyN1eD7Bqi8lMjvjcacw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y9mxQDoF1wSWylAI/Zu7qQJy3hqPBdEE+JtB0tQjCKs=;
	b=veFAcwfxskKxXNNXMh4mUl5DjZBUQlBZJeuaPtkT2hZinGJgYMbZ5mK3wruffuyQn9jW
	 jO8hjA+Qg6H6sUssH/tUCK9To15RxJcfRZP9VQM7XX/1m6hlg1TfKQqipA5qrVvySMw6Q
	 yYjTpV+Y2HjsEGgCPlA5BSQXF4QI+ZDHl5JtRvgZ7Fr8DqswzbI7aJLxrgTyp5Cg72D1W
	 k6r73/AX+4HDJMbMJNSsTnjJuB9oe1yl6wdVrikK/RlfgXeDnaYi6krT/4ezOK6Aw2WQ+
	 3uqtgBV0PmlWhbUqXFS+RMbyRlyugjnRf85KGntmlmlmvfUYQUNMY7c+KmoctJdR8Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sl+TgD+/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB23606A330
	for <linux-efi@vger.kernel.org>; Mon, 21 Dec 2026 22:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl+TgD+/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6CA1F000D9;
	Mon, 21 Dec 2026 22:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797893377;
	bh=y9mxQDoF1wSWylAI/Zu7qQJy3hqPBdEE+JtB0tQjCKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sl+TgD+/5ozEe0gy7zmlqRSoBSsq2+4Ca5nI0b0NSq06gqX+ClkartE2yoZWGDOl6
	 gHTPQQmcQbHccIVHy4w8zoUTktwoGI7hiKZfbBc5qPUFTDspwf+fFQNUehXxrgvMb2
	 U2cRWPNMtQUdDgy1w521dNISZpB3KjqwYfsqC4Cbj1A0CkFf1u/t3mwRxvlSU+q0nW
	 MFTGZymfHgZptnrNgoNji5Sh9L8q7iuj32XMeA9UxrObypd/OZmLb2ck7ycjJOKrk6
	 JM4g2APY3zi0/4WqXnQJIanlcUPTT7g8SDLJ4N/IjdYgLg3CyLC1TpWv1BdpgqjNmS
	 A525GLzD1Rg5Q==
Message-ID: <sashiko-outbox-283452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] efi: pstore: Skip variable names that do not fit the
 read buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>, "Ard Biesheuvel" <ardb@kernel.org>
Cc: "Kees Cook" <kees@kernel.org>, "Tony Luck" <tony.luck@intel.com>, "Guilherme
 G. Piccoli" <gpiccoli@igalia.com>, "Ilias Apalodimas" <ilias.apalodimas@linaro.org>, linux-efi@vger.kernel.org
In-Reply-To: <20261221-kbug-l2405-v2-1-cad4488f5af0@illinois.edu>
References: <20261221-kbug-l2405-v2-1-cad4488f5af0@illinois.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 22:49:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] efi: pstore: returning 0 in efi_pstore_read_func() aborts
  record enumeration
--

commit 6ecf23673b94323e98c575329ca4d8ff7dddda93
Author: Weidong Wang <weidongw@illinois.edu>

efi: pstore: Skip variable names that do not fit the read buffer

This commit adds a length check in efi_pstore_read_func() to reject EFI
variable names that would not fit into the 66-byte stack buffer along
with their NUL terminator.

> diff --git a/drivers/firmware/efi/efi-pstore.c b/drivers/firmware/efi/efi=
-pstore.c
> index a5db3534f0a63..140316f9e98d6 100644
> --- a/drivers/firmware/efi/efi-pstore.c
> +++ b/drivers/firmware/efi/efi-pstore.c
> @@ -90,6 +90,15 @@ static int efi_pstore_read_func(struct pstore_record *=
record,
>  	unsigned int part;
>  	u64 time;
> =20
> +	/*
> +	 * name[] is parsed as a C string, so ignore names that do not fit
> +	 * with their NUL, like other names that do not parse.
> +	 * efi_pstore_write() never creates such names.
> +	 */
> +	if (ucs2_strnlen(varname, DUMP_NAME_LEN) =3D=3D DUMP_NAME_LEN ||
> +	    ucs2_utf8size(varname) >=3D DUMP_NAME_LEN)
> +		return 0;

[Severity: Medium]
Does returning 0 here abort record enumeration instead of skipping the
variable?

efi_pstore_read() returns the result of efi_pstore_read_func() directly
instead of continuing its loop, and pstore_get_backend_records() stops
scanning as soon as psi->read() returns <=3D 0.  The existing
unparseable-name return 0 path has the same problem.

If an externally created variable under LINUX_EFI_CRASH_GUID has a name
that does not fit in DUMP_NAME_LEN bytes, pstore stops enumerating and
silently drops all remaining crash records.

To skip these entries, efi_pstore_read() needs to continue its loop when
efi_pstore_read_func() rejects a name, without confusing a skipped entry
with a valid zero-byte variable (which allocates record->buf and
record->priv).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-kbug-l2405=
-v2-1-cad4488f5af0@illinois.edu?part=3D1
