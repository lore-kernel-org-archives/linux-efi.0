Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647377;
	b=FoOJElsnL6pEBK+Wii9TUXpXu2+THT8YgSQA+HrVmmV2T/7I3E63nVfVzGap4JjB04K8
	 V9NB7BCuAww5Ot2IGXm2L4EaK4UyxAx5xc1GDETzLL4z3ogemfVC9i2qzHk7NvX6SyaV0
	 vRFMkO7cxRgKt8rlLDmDYOcLlgECXDCwd4xwDgXgmmH7OkI210tfii392ggAc7HLB/+yW
	 KF3aSNNJsJOpcHbh3tL2+qGFY0h3eUHcy6DLbg+FG5GA60rpM29kf694RFMfdFLqe+nQj
	 Pos2AuYspjHc5PQ1ZacaDzUk9CveKYR/DEP8ibRXufpC0m4d5Xj6s+fv6rUnczGIaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647377;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=IDEoefOx64nKYKlQaSzXxEJoaomXQqwO+JOMH4Ko5Pw=;
	b=Dc8IVyW7X3vlQYhjLqxKJs5urJkVvVxPkVSMR4mjg5iQVGfxo/pZecQEiiaBxpdhUaf4
	 aCz8Z1SfyQDkxJ3DDacXFuE4Su5Jw1lw7G3HXjfz5HGsPJRJs6XLuSNFizx+YGaLUSGtr
	 pS0eQdyDa5pMJHKMT/kvJNbEH6rIpaNuFNHy+bssQiwTfTrndiMaSTPwGO30ci5WKUkeH
	 eap2ZQsbDmNsps4HlxXYJxyDIq5+R40kzHD37R/vLJWTMWNhji/TgUKVhFq6LRJ4kzZPW
	 P3OOlHAbgDEI4NUmENRouioK/Xek4s7MEMx+wcz7FHY52HC8LTEya/fDdaZqkPXXF4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoWVji6C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775C3606A31D
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 12:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoWVji6C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0799E1F00936
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 12:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647377;
	bh=IDEoefOx64nKYKlQaSzXxEJoaomXQqwO+JOMH4Ko5Pw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=RoWVji6CckR0a3qAKOY6LK9K9Vt5ibnnu1tXo28kOdZKgDSvJtneseUaOSPa4HPOi
	 pBFGyLm8G7eQYNjngoABxw9UfwvetrXWIg7OxtpK9sBDoRj4EAy8o+vAzAQhhv9Kxv
	 E4OLevcOhiiL6hkO9uHPvt0/P+B3bnwWPqrE7hPt7cSz11Vhk1pRYaYqgZObDoP7q4
	 Mz3u3NLf9Vp2bcE46KkOWtqnlmbJEjBzhcIDJBQw0L4eubvFmboWxmCurthmCDY4mx
	 TiPXE3CIvkmx5IjQlwpN4RMAcdZWHw1djTjFW7ggEH16u5DlEcNNOVzDJh52ZYdxI7
	 9PwWU9EVs6gow==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 710A0198003A;
	Mon,  7 Dec 2026 07:42:55 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 07:42:55 -0500
X-ME-Sender: <xms:zakWazX3Hl554BbAzfHJQtkmqowvCv3NXwPeFHzd3aX-F4Erd-3mFQ>
    <xme:zakWa2azs5va_4gLqJD3K_PLZY3BMRGGaeYUjDxaPedziYWBWd67RJ1NI_ikd6dtb
    gTsYbhyFlVYHhQGqiH1DCeqmIzDCgh4RJxfL8tRp8sohRbVbxTuN-9D>
X-ME-Proxy-Cause: dmFkZTFAmr7mV6lnJ9yRTeVvC+0lUTsjUaH3Q/K7UDtF3KpPKDiGpXPn/eBYsdRYWZhosD
    +O+/zMrjQ4D7+9VjNSLI/vysAfn5Zn+kSUb9cYAr0cbycv/+dHwBIl4etaRD5v0PhoCY6N
    vEUj5D7PeS/QYSrwnRnO0YERNrBOTZPr/ExF9R1tGJwQgl6SaRQS8I/hvIGu4Ts4RE2FXi
    3jOipMqcE4tvDWU/qMjV8wtW0wwGgkbZ3uPItE7LvV5NG3JqbZGxTim1dVCKYkb+TMAdrR
    /C1wjv8K5CvX9LAs5ZgdHO+Ol4nzf9rCIpn+GMDyGUyKitO5Hzur3rv6uBAE2r6fsM6ONE
    iOAF473ji1kJC5poA2cCGwJXx3UK2xUBYhJZ7JD8neAK978ArNj+UEjyNI962RNC7ahxIT
    9g1y0dEFc70XJOpp+yghSmGeGEsaqO1JZs3nhiMzqOYDVpLT6Xn23vPJXJGnBw5nvu9UkD
    +4LBOIHw3Vd7bL65a/ejTD5A166+WMn3xe/ZdvPD5Ygnn+9jkreAf67OY7hx5FZm2LgJ0x
    lQJ1s3HpeNzUyXlnmmVwTAsADlpjSCNpliN1vAs3Dk/BcG2TcVrO5EtdGJe5fFjrkv8Dzi
    rH1ay0+qriBwE5izdFja4350c/rIaIgv7IxuSFxgF4Ek7T88osdZQMr9geIQ
X-ME-Proxy: <xmx:z6kWaxgzcJuKgiBJNGT_gnoOSgdxizqjiRCwNDZCSGnwa9-jX5ZeIQ>
    <xmx:z6kWa8DIz78YDesTmIon9_DMhcjw0TkyNdCFHhpjPJoVracAnXJGJw>
    <xmx:z6kWa75ilX7vEYR4oUAkPwpPN6kDdctUFBZSkT7Jb037lDHkx8HM8Q>
    <xmx:z6kWa5HP66njt_2recUmOs-uwC7XtiQJdkOO4rWR45JRkludHDXA6w>
    <xmx:z6kWa-BoCtcvl3tF01txdygzdyS-vgr-H6OFWdRVZBZmMqbLIb90Dmxq>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7D5D4F80093; Mon,  7 Dec 2026 07:42:53 -0500 (EST)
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
Date: Mon, 07 Dec 2026 13:40:58 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Christopher Obbard" <chris.obbard@oss.qualcomm.com>
Cc: "Bjorn Andersson" <andersson@kernel.org>,
 "Johan Hovold" <johan@kernel.org>, "Marc Zyngier" <maz@kernel.org>,
 linux-efi@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>
Message-Id: <b78ad306-0d8e-4fad-b088-fd2eed4ca9b3@app.fastmail.com>
In-Reply-To: 
 <20261205-wip-obbardc-qcom-t14s-gen6-ebs-workaround-v1-1-546dd3885e38@oss.qualcomm.com>
References: 
 <20261205-wip-obbardc-qcom-t14s-gen6-ebs-workaround-v1-1-546dd3885e38@oss.qualcomm.com>
Subject: Re: [PATCH] efi/libstub: arm64: Work around EBS failure on T14s Gen 6
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Christopher,

On Sat, 5 Dec 2026, at 19:49, Christopher Obbard wrote:
> The Lenovo ThinkPad T14s Gen 6 (Snapdragon X) suffers from intermittent
> boot failures, with ExitBootServices() returning EFI_INVALID_PARAMETER
> even after retrying.
>
> This appears to be caused by the firmware allocating and freeing small
> blocks of boot services data within ExitBootServices() before validating
> the memory map key. These allocations seem to fall within the 256-byte
> size class of the edk2 pool allocator. If no suitable free blocks are
> available, the pool allocates a new page, changing the memory map and
> invalidating the key.
>
> Work around this issue by allocating 16 blocks of 200 bytes of boot
> services data before obtaining the memory map. Free all but the last
> block, which prevents its pool page from being returned to the page
> allocator. This leaves suitable free blocks available for the firmware
> without further changes to the memory map. The retained allocation is
> reclaimed along with the rest of boot services memory.
>

Sorry, but no. Horrid hacks like this do not belong in the kernel: we
(as maintainers) will be the ones having to carry this forward 10 years
from now, with zero burden on the manufacturers, the contributors or the
users to let upstream know whether it is still needed.

The underlying issue seems to be an I2C access to the EC from the DXE
core inside ExitBootServices(), which allocates and frees memory (and
violates the spec)

So instead, I'd recommend deploying a small UEFI driver that simply
uninstalls the QCOM I2C protocol if EBS() fails the first time, so
that the second call omits the I2C access (and the allocations).

Such a driver can be installed using efibootmgr as a Driver#### option
that always runs before the BDS selects the boot option. A distro
installer could easily install it if the user is not savvy enough.

Claude coded up the following for me. I have no way to test it but
it seems like it might work: https://paste.debian.net/hidden/01122de1


