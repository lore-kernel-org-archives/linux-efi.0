Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754670;
	b=WExP9q1niMoeNcuuVB+LSvSqGuEI6loeNqcyoTobVJ+/k8grmsqbUWjZc6c1361ECqpN
	 6fnxfgHLC6XhPKBc/9C1Pl3eklQi+fSs5uO/vp2syHCN/3jIwZEiJP/h5J135AOJynvNw
	 yll/cdUh51Y7DeGQvvW25od9VU7/GFBbV+ki7pUIkqj2/pU+wo8OxxKs1XeiwPMTMkvzy
	 BAvpfpWJqhUzqBuI2I5pN26aMY7yk31UDFBkdyHOWoePRm4ntNIPm63Atj05c2ZhkZrDH
	 kPIgQR3xXNCsx92v/Ndj8YHn9gEKMrHn1F/Al4ywenkYGE45z+4WxUCS8CXj0NZeF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754670;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=uBjmUhWy9JwjN+LmVlXsENJ+OYUw9afeTOLfDlDwb2A=;
	b=FE7NdQUN9oKHnsi1EuGd4EA0c0gHr2zYPiv6DFegc9uIMadv47TGS63DXtrzOmpqUswr
	 aMvmGOZdHxQlFIdvg62YT1g5qOELKNf/QT+AA2kOOBMYaafxaaio1Qfxptjl76w6jITMr
	 BJUE25RYNBvBn0UdQIrrIEYn+0tKO/gcx9HLyz061payp+L7MRHgEucwG8vCVVHk8FX66
	 YqLZmPrCCZDv8mJIfiUXYTV87BU2WhHmyS2MPvQJeowCQaDovO5zOLFqxuBo+Fpt+BQZj
	 q5uRD+RC1IUV4mKSiVBrNhLdjCk6ohhjJp1f0PPKpQXjfqTnNHNIM7mGIJcAQhh0SSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfqMfVHZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD12606A31A;
	Sun, 20 Dec 2026 08:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfqMfVHZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D9C91F000DA;
	Sun, 20 Dec 2026 08:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797754669;
	bh=uBjmUhWy9JwjN+LmVlXsENJ+OYUw9afeTOLfDlDwb2A=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ZfqMfVHZF0TKRsRi1MZ1VsFNrwE6HRtDwQoC6PHRC7W/PAyyePVVrD5a75sYYg6zW
	 ehrQai0d65hivB82Rz4mS2OPszt7YaYVUOzDbTT7uoV9uUkIIzklAJD4Ecs/GxrG2Y
	 euBuTffJRIrSQXM/+ta95umnDsIhne+e02mH69ddC2lpLueLcCSvDOX/bZJpbIOLOM
	 1ZAkU4TbUHFEZ4KOpQ2VCxuMem60rWievVM0AVGEhq7A+VQF550JQMbvkwT4hWscXG
	 jvPyEIPlB3+aVouMlXrp4SXDdWCraBJBGEX4UDq8n7omfj6IeaSU+gBUEBVkNfuVp6
	 LP2gWMygfkgOg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 53F8B198003A;
	Sun, 20 Dec 2026 03:17:47 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Sun, 20 Dec 2026 03:17:47 -0500
X-ME-Sender: <xms:KY8naxbVQ5nd0Uhu1xBjcFCOwmuOVCfhwegMo2Px2oHH4Hgr5ifatw>
    <xme:KY8nazNSKpOLLmWLxqMBrgg63FxDsi_zLzgJiP8vO9KmkHhOp94LMVbmJt7KNpCOL
    Y_CE_LKrJR-4k_pFTysfXgMig5lw4_h7-w7tz7n--vW2u1pI2Lv4DHw>
X-ME-Proxy-Cause: dmFkZTE4k+e14eB58F3+IVhL867MDEcDUbj6J5yYpUYeAjy9tzOvOoXFaSzhWSxSYQafX+
    IZcQDez1zb38VvY2InbUyA5iBQJ9ynE9a1vY6IF/ERDfCOreEWp+KnWmHt8JKVmKXw/uXa
    IT6yY7aDRCE2bxkANkJ6+QkwfTkseLLy9napxkYYpuzlDn056G6xNSrRq1IULXceYGqhBf
    HlS/Dxgqemy3ayjnF9pGp/MrcbKUDUqGCz1bRy5EivjxlzAs0yU6RUPUzAGxBNFiHzXSxA
    Q2e234Y/i5l8IG1vwk2ibLErYCU8e2JROwg/0sRKVTJSmNf0lSB8VvLsbxh/FBetO+PTpn
    Ihn36Trv6OWDA/zPeBDFDUtj6C1UOqRQ878a8uzmHIxaKYA9P+jKAiNzeGyTL0JohMsn8U
    X87ipVUgVwxKC7SfadX01/hm4nwIBf1Sins2cGYUlucfPG+QhOwV3psD58ukiqPEWfzPxc
    uM0YL7rqH9gyR6SVHf5KIRgqDROwYE4EBolwbNgVhJP93F5oXEd/J1VaQbBNvpMGuo8enc
    vuexkKfm+D1T1ko45a+pi1uQHy5GHPHluX3rNowWBhr6XDHa/CAoQzgUieFCwdUTuF0+5H
    t0k9DTgfLKPh0heUXbULoZnmtTM+klmFI+0iNWeroiJv6KqJSHCieKTzyxcQ
X-ME-Proxy: <xmx:K48na_ALZLE-VRZQHFsVE8ugHMzRwbDYLZAjl588b9rFr125fR6dgA>
    <xmx:K48na_kU4N3pg79LCeIpJQG0buzAib_DHvRxAANzEx9vW4PbBEw49Q>
    <xmx:K48na6f_poLYDc7jiCmgYPNJg_HkGjsbr0COC2hUccKiYJDu1PAvug>
    <xmx:K48nazTfJ7kwqUVx-94gzCRg3JwTZ8KwFqyOMilozJxrxVhhNQkKwQ>
    <xmx:K48naxt__xeB98YXHZbCowmwol6bI_n_KGW6_3ZTpzF-tbdjLdNB1nUv>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5ECE3F8009A; Sun, 20 Dec 2026 03:17:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AgheDODeHiws
Date: Sun, 20 Dec 2026 09:17:25 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: weidongw@illinois.edu
Cc: "Kees Cook" <kees@kernel.org>, "Tony Luck" <tony.luck@intel.com>,
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>, linux-efi@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <7a582955-ef76-48c9-a134-60853287fafb@app.fastmail.com>
In-Reply-To: <20261213-kbug-l2405-v1-1-fc211ffdaace@illinois.edu>
References: <20261213-kbug-l2405-v1-1-fc211ffdaace@illinois.edu>
Subject: Re: [PATCH] efi: pstore: Skip variable names that do not fit the read buffer
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Mon, 14 Dec 2026, at 00:49, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
>
> efi_pstore_read_func() converts an EFI variable name into a 66 byte
> stack buffer with ucs2_as_utf8(). For names that fill the buffer the
> result has no NUL terminator, so the sscanf() calls read past the
> buffer for names with a long numeric tail, and record->priv is left
> unterminated. Skip names that do not fit with their NUL. pstore never
> writes such names, so only variables created outside pstore are
> affected.
>
> Found by a static analysis tool.
>
> Fixes: 5ee9c198a420 ("efi: Add support for using efivars as a pstore backend")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
>
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/firmware/efi/efi-pstore.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/firmware/efi/efi-pstore.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/drivers/firmware/efi/efi-pstore.c 
> b/drivers/firmware/efi/efi-pstore.c
> index a5db3534f0a6..4928effc6b65 100644
> --- a/drivers/firmware/efi/efi-pstore.c
> +++ b/drivers/firmware/efi/efi-pstore.c
> @@ -197,6 +197,17 @@ static ssize_t efi_pstore_read(struct 
> pstore_record *record)
>  		if (efi_guidcmp(guid, LINUX_EFI_CRASH_GUID))
>  			continue;
> 
> +		/*
> +		 * efi_pstore_read_func() parses the name as a C string from a
> +		 * DUMP_NAME_LEN byte buffer. Skip names that do not fit there
> +		 * with their terminating NUL; efi_pstore_write() never creates
> +		 * such names. The ucs2_strnlen() check bounds the walk of
> +		 * ucs2_utf8size() to the first DUMP_NAME_LEN characters.
> +		 */
> +		if (ucs2_strnlen(varname, DUMP_NAME_LEN) == DUMP_NAME_LEN ||
> +		    ucs2_utf8size(varname) >= DUMP_NAME_LEN)
> +			continue;
> +

Could you move this check into efi_pstore_read_func() please?
