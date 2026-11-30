Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055617;
	b=cNcCtIZuwQlV8o2Er+0KjxEmaRDTINaDJDxxXBOA+V6BEBOyItbTaW6A9gI8BOd521eE
	 7s3ixnH3bYjsQFY5bkM79GCGKmUG9UHw9nEa+MAYy8m/DzcR204+uynWx7oXSE4LPRzaV
	 YS9Y4JqEw1XNjm1LwalxXukEdauGsEP0ZSDb5xBR8tUrGHvfaXGUtow5Gh0+6PPoBxx+h
	 0i678lSEaUgevZGeUl3eCV1SHgjCF7qEH7HUVkI9NUso1b4BMKib7CCApZJbIzIfxLIdN
	 R1GXwsJW1ogYOx4EJm1ygG+XgCzWcVsZpHwGdOgv3mGO9tp4DFv7u6uGzQRRb65Gphg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055617;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=UuEdgq1wCZJlhA9bS9WiiQO89ORj8kNHq6ie5J+9gjI=;
	b=zS5sW23rDglCeN0GwytAXcKnZ9SnXb4fW1XD1ULRLHZNecDx69WBCT62LzlaMitGqomN
	 KGdEFWhXRBGxAEGn+xmRKYxqJSyyol0rtEoN/MZL+gkglleCFf843LGQHJRxd/YLSlXnx
	 JzZjcgKDG0cRh1QGZhVTcrWz9AuHMFDiXVuXFgS1CJTWqNo87weHMQueysKmxIgIRU9+s
	 7vs/JJshoB9l3kVcLbID1AHgzkfRDK+mDr2572EoWpHhF0UdlH5Mj3q8zMzqqgFP83JTA
	 knYGo0ilcKD5957zbSR1Wo5+/L6XidS5bQX+x2h0hpBSJelS8+9dWhW59Ki/JnFYTwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRPPzbuW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4E6606A31C
	for <linux-efi@vger.kernel.org>; Mon, 30 Nov 2026 16:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRPPzbuW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CCB71F0092B
	for <linux-efi@vger.kernel.org>; Mon, 30 Nov 2026 16:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055617;
	bh=UuEdgq1wCZJlhA9bS9WiiQO89ORj8kNHq6ie5J+9gjI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=gRPPzbuW1tnH+s3hEKkHPGZpFJhGJ/5jagS9HQ798/soxP1AaG6JzVYHihG4Y1Sqk
	 nwfqZtzVfMNDtG7XpwOvyGCxkDaRhWSENM2odGseXaGqsy+4x+yZELnTFKgqxw8UHN
	 LXdJkZxMMMgtsBlzINDGmo09/2N5rI9jd1J/O557REdJcLdO0G0ohxtI/tc+O1oZrJ
	 R3jUct/2QnGVgO3hZJkaIVKZ0Qbb8ldYUnOwI20ehBe1E4LaA8YTQ6UsKFrysUCxnN
	 bE0F7vNJWh6vvgHHYT057aIPGOqXLO84Z6VShw6X6eTiXqdjTCNpzOkTmGIdT+Urer
	 y0+seDhWUgpKQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 83FE81980047;
	Mon, 30 Nov 2026 11:20:14 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 11:20:14 -0500
X-ME-Sender: <xms:PaINa60tE0n0YRGTqhC6wzBHFT_H6xDvCLARPF7AO7OaeNme4e9DlA>
    <xme:PaINa360PlU3BTTUYAvD3kzt36g7vgkhTNhX_UbQbZar0HKxNRZE9dlytcTHdqVAg
    bvwcEJwy-q-ddSbFIxBYWltzH5VUt9nwt92WrwWWjNmBEeUCGSc9dnu>
X-ME-Proxy-Cause: dmFkZTGUbn7H1VOeb1rQaNjdCjXN9n4SE4GIZkQA23eHva8UH3VNiA52GuboUgndLXUQ6Q
    7P4ASiXDiC2vW192F3U2tqsM/o4fqq1WzLlqZVl3oeL+A//8X9gPWMsT6DuQmUp7QYON5D
    6Mkx+zMPia1+/7aGEng9ZloeIEpiQN9KFMICERJdH5nPVksNdSMRHw4VBLm7Fv8aIdGhmb
    bTguTZRwNpPy+NpgbeNi0V1sekY1lQzcaRgyZNShuiVXLaqOul19YB6O9L1RcAV8TFOEiP
    9rKixwyYP0HWAHugRWKkfnMNA6qGSivi5hiLvI+0/N/XMlipoK+zdwcZqWS1iXm9hbBmgf
    Y10TMGboMa+lc+tA5X8pkj/Q+iv/5Et6Mk4NzRJtkHTA/vmhPQz9frZrXddeR/soQ5Ckho
    GY0NKCY9Jz7F9HzaR9bRPba6ZFdVF84i9kPOWtifcCO86wp5Oh2dEfn+Ds3aLXBdBDhsI0
    J5QNj7RIQiKjX8xBN2XVHMKhkB+GbmGOrhxCuvL9ue2yrQno/OtQohStmdMakdwu7x5nMR
    IcWF2VlWuWI451xrrL7R6s+BDQ53B6MalTZJrSNSKvTj4reS93PntL/FtzQNYbZMoJuqKl
    mGRYMqpOg4k93XxYLb7u/pTBvjyK3e8/zQmXki1sxtJEjFtu/3y66UPyKyqA
X-ME-Proxy: <xmx:PqINa7_h2re7mgZAxdeffhf4ku65A3fkfBSIycGexn26vxZLfTPFSw>
    <xmx:PqINazIGrvtBkbHHQYpspU_MeDlo44D4Za7bFL-7JB74CCUs6rWR_Q>
    <xmx:PqINa8iirBxqE_oFXGfhhQiCYp-yvHl3HiQn49AsI8TzjbJiTGwFrQ>
    <xmx:PqINa77lTes7XlfDau2cvXfsjkjDvKKluIY_vuCclPd49OYevrbXUA>
    <xmx:PqINa8YYzl5mN05YPfN08Z6pjl87DmCBafi6CvqlfGCRDhqYn5E1DXSb>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4FE1BF80093; Mon, 30 Nov 2026 11:20:13 -0500 (EST)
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
Date: Mon, 30 Nov 2026 17:19:53 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Nathan Chancellor" <nathan@kernel.org>
Cc: linux-efi@vger.kernel.org, "Nicolas Schier" <nsc@kernel.org>,
 linux-kbuild@vger.kernel.org
Message-Id: <885fa483-83b2-4296-84a1-3fded5ebb5c6@app.fastmail.com>
In-Reply-To: <20261128201410.GA2897137@ax162>
References: <20261126224400.10147-4-ardb@kernel.org>
 <20261126224400.10147-5-ardb@kernel.org> <20261128201410.GA2897137@ax162>
Subject: Re: [PATCH 1/2] scripts/Makefile.lib: Capture decompressed size in ZSTD22
 metadata
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Sat, 28 Nov 2026, at 21:14, Nathan Chancellor wrote:
> On Thu, Nov 26, 2026 at 11:44:02PM +0100, Ard Biesheuvel wrote:
>> Tweak the [unused] ZSTD22 compression rule so that the combined size of
>> the uncompressed input is recorded in the ZSTD metadata. This allows
>> ZSTD standard tooling to query it.
>> 
>> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
>
> Unless Nicolas has any objections, I think you can take this via the EFI
> tree. I doubt there will be conflicts in this area.
>
> Acked-by: Nathan Chancellor <nathan@kernel.org>
>

I'll do that, thanks.
