Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328201;
	b=fRZsuEA7gZhrcErD+uEu96PfzmFvU9c9oXMumkqAOZFiEk1jIAoCrPaQL64C2pIxj865
	 eNsT/77R6UDXWTPL+n3sfeAqUD5XiCgWPoZN+5QARXEMtQ5Bx7w3I/pCgB4r8oXdt3qni
	 nf/v8NKxMK6VPT/lcnt855/bRTy6tUUJpMKtQIMwWkfNS1kPSDcTKLO3OZ28BMVnaNZts
	 d/MsWq0HSR3lJB+NBcOENaaONf1LteYFsqnrBJP7Eru7M3CkJfKJpWMDaFr9IImp2gYZB
	 +g76e50PYnICJ3WOAQhY1dN1YMX9z4ElGwFR9n9DjLjFUB/+y9Jn2DRLfnhGnsypsSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328201;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=sybCXrINeWrZCVPR8bVpBbt0xS/y9MFUm11Dpf8odr4=;
	b=Y6w2/R7E5oyPGWebZft0dRWIbdvdsm0stRL76zkQ6HURZ4dt3ImX/r8oHoBhwArKGS/O
	 Bap4pHBLXLkxl571LX6bGV5pN2k4rxEEnMHmKq5oErn71PEmjqRy2ESy7PHB9mdyYTiQ+
	 2FqB+H+mNcadB8dvJr9K7PIJ7Nw1ayzUZ5McmaHgvQMzK7/Be7bWhMehWD9uJdNgLb0y1
	 ic0mzz2ykYpPpCCKtbRO4esgv2nzRfrJpvVeMIJZfLCj1KJRYEW58nfB9peGRuCHmtuus
	 au8H/oaM0shaSOf1FW6mUXxIRur3g/dEydGPMA1hFYvbxUFJIxrX14uOd5wyVn3jFGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RnNz7oBX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RnNz7oBX;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83459606A31D;
	Tue, 15 Dec 2026 09:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83459606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RnNz7oBX;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RnNz7oBX
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2ACF3223D2;
	Tue, 15 Dec 2026 09:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797328198; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sybCXrINeWrZCVPR8bVpBbt0xS/y9MFUm11Dpf8odr4=;
	b=BNgUEzEttpxtZgtyp26vR6Akrmco0atLNWCrnNApW0Akm1JmiPOyBIAAbf+8bh7JCuiFBu
	hRKFjLnOWt6sa63SsCpgG53dZFWloXE9ZJoMBRJxpwQirWSHS/eWLKU8gtueKg1UUe3Meg
	csNrZtoL7E5fGAVG3OkYYnMTxjMXTMg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797328198;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sybCXrINeWrZCVPR8bVpBbt0xS/y9MFUm11Dpf8odr4=;
	b=RnNz7oBXIv78v+teqcwaqOy6vg/+1Cn83DsV+3O6ixKVaebgnAMfqWsgIW2FVV7NQ14f7B
	uvsv9r72s2ohJOBg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=BNgUEzEt;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=RnNz7oBX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797328198; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sybCXrINeWrZCVPR8bVpBbt0xS/y9MFUm11Dpf8odr4=;
	b=BNgUEzEttpxtZgtyp26vR6Akrmco0atLNWCrnNApW0Akm1JmiPOyBIAAbf+8bh7JCuiFBu
	hRKFjLnOWt6sa63SsCpgG53dZFWloXE9ZJoMBRJxpwQirWSHS/eWLKU8gtueKg1UUe3Meg
	csNrZtoL7E5fGAVG3OkYYnMTxjMXTMg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797328198;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sybCXrINeWrZCVPR8bVpBbt0xS/y9MFUm11Dpf8odr4=;
	b=RnNz7oBXIv78v+teqcwaqOy6vg/+1Cn83DsV+3O6ixKVaebgnAMfqWsgIW2FVV7NQ14f7B
	uvsv9r72s2ohJOBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CF0CE13408;
	Tue, 15 Dec 2026 09:49:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id H6EGLEMNIWuFOgAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Tue, 15 Dec 2026 09:49:55 +0000
Date: Tue, 15 Dec 2026 09:49:54 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Chris Mason <mason@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, ljs@kernel.org, 
	linux-mm@kvack.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
	surenb@google.com, mhocko@suse.com, jannh@google.com, shakeel.butt@linux.dev, 
	oleg@redhat.com, kees@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org, 
	ilias.apalodimas@linaro.org, tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <ayEM5LvknRG3IQ9k@pedro-suse.tail5790ac.ts.net>
References: <20261209214808.21440-1-mason@kernel.org>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209214808.21440-1-mason@kernel.org>
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[36];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	R_RATELIMIT(0.00)[to_ip_from(RLziudqfrzo6b7hzgpxksh1d9i)];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 2ACF3223D2
X-Spam-Flag: NO

On Wed, Dec 09, 2026 at 05:00:14PM -0500, Chris Mason wrote:
> Once an mm_struct has more than 2^32 references, mmdrop() frees it
> while it's still in use.
> 
> mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> Files like /proc/<pid>/mem hold a reference to the mm while open:
> 
>     open 2^32 such files
>       proc_mem_open()
>         mmgrab()               /* mm_count wraps back to 1 */
>     close one of them
>       mem_release()
>         mmdrop()               /* mm_count drops to 0 */
>           __mmdrop()           /* frees the mm while it's in use */
> 
> The fix used here is to widen mm_count to 64 bits on 64-bit kernels.
> 
> Fixes: 6d08f2c71397 ("proc: make sure mem_open() doesn't pin the target's memory")
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Pedro Falcato <pfalcato@suse.de>

This looks largely ok to me (particularly as mm_struct is already gigantic,
4 bytes won't matter). But I don't think this strategy scales for most other
kernel structs.

-- 
Pedro
