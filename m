Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798031233;
	b=lnkrr6HWuQo/SY3WRcPuWdob2kC9oiXUg6VIGaF5nlVO5OiPQ9kTxi21drMbaFrtLTkB
	 YHU6atAyN1QRrxb22Kzb9L2T9Fc3arW2js+CzLmShZWjmqwaxYE8OzJEslwuFwUXGpEyh
	 3weTKv3cpoS85reG1VSx2oUVRiV72ywXzGYrfbuoqmpRNDVE51FypVv3np4quYd9TiOsM
	 61ugwSmXYtVnnLtFzUqRTSrpZyRGcqHnuE2TP9QN5AvxtSMgJNFL477SN73onuL/W+Mv3
	 LeaT7yq/6pvMiIDnNXHTQeLl6ZCmyRarXf8oXs5RkztQN76iq9dW8ujJF8SbpCg7ZEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031233;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5lJ+gNhue5przj8ZT5Aza+u02yLUbkJcmr2qagewnug=;
	b=s9qgtE/A3sS1MMWaWnBsowwvU5Im8PRCthswqDi+0M55v5Lkm9OExTSgyYxCg5zz/7Gj
	 dMuUXYtmIeeSSLvfcDAMkTe23IRfNAltUlgRBKa1HbkqPb4AdcMEl9EqGztRFwOie9F16
	 1X0e3HG7R5ZsIK0MbM1gcv1hredHHRzwtsfk5SJRielLW50+b5EGuIRfKMGgBCfFVIRMr
	 GWKc0aCiJpenFF8zlOkMH2FUcBHNcKcfIoR8JAVaA082hjK6gk5RieRgk9lYLlk/UQ+/F
	 +8E6u2zYejrQ1UTGiWIthuTSR9X2RW1AWC7tN446qxuz0xqLuthWYS9599yRzqwvjfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kontron.com;
	spf=pass smtp.mailfrom=kontron.com;
	dkim=pass header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=Lyqdl9rO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.90
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023090.outbound.protection.outlook.com [40.107.159.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2BC606A31F;
	Wed, 23 Dec 2026 13:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kontron.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=Lyqdl9rO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OgmU3iqnKe5ws/VZBw+UajeUqrcmlWM7MeJQtAlGtGO91teSykmGMHYiAMMiKdArMx7O0JVHmdAAppXHwZyOpg191MxElGVlh4rhxzB3U0JmbF6zxVQ8HGLNpK4PgnCulgtmksQHuc33CAxAwjc7BdLoGnsIF1x35Sc7/1nnWpr3o4lWbI/YfZDdvRjq0/vD6NWbQmTtwQpx3sXmAqU6xfHVLapPFnajy8ZMKyuVEe1ddk2sPtkeK2MpKBPgRiRsPzbhNqqDQc5NRHeC1BLXd1Ilt/6LBao7AXSZbMEnogFlGlGWnQSnAarbFvTD0/MinPsWgO+WnNoabzmTZWiFyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5lJ+gNhue5przj8ZT5Aza+u02yLUbkJcmr2qagewnug=;
 b=Ej5ZebX4tvOBzBgNjHsgWjQiWSXLmJFPD+XviKNf6mxDSEN+sdWIDwf+DLM40D8AxJrgr3U1Y8a66UhiLVGi55xLDWpXFQ17n+7ECY/fDnWWiCuQUObx5w+MNG6PnImW5e9wwpCvsHNvYglqPjYeJHcFwnMC/+3caB+zbXoIEr1+bvjgRpt5KTn8qrLwou8S4tlf6T9hHODuYrapyn/u5wkzmHiDejPYETlmlElWXK06hsLwt2pJaCO0rfqmchz2wCTdCWYRfsIEreIvWcjnNuUhRZX2EKb4Z1SUzMy2e/0zlehfC0r0iPp/rZ+zZnaMXSQu4oUlProlx1JMjuzCRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=kontron.com; dmarc=pass action=none header.from=kontron.com;
 dkim=pass header.d=kontron.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com;
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5lJ+gNhue5przj8ZT5Aza+u02yLUbkJcmr2qagewnug=;
 b=Lyqdl9rOztp8Rkk++Xth3lF8gle37SvsEgAvxFgPlg9nrdtlSXSQ6lRuTiO02dq+MLsEHDEVMX/2RdA4UCxMv0C663Oif0OlsfYb5CTq6RgXD7W1skG1xC41FlaTlu4aMsc15l67gyibqbKK92dEViQUGdjpHY5SeX+H2wcu1mI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by GV2PR10MB6186.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec
 2026 13:07:07 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 13:07:06 +0000
Message-ID: <8d50d79e-c127-4ead-b65c-6b64a88d6e0a@kontron.com>
Date: Wed, 23 Dec 2026 14:07:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6] firmware: dmi: Add support for reading the SMBIOS3
 entry point from DT
To: sashiko-reviews@lists.linux.dev, Frieder Schrempf <frieder@fris.de>,
 Jean Delvare <jdelvare@suse.com>
Cc: Adriana Nicolae <adriana@arista.com>, Ard Biesheuvel <ardb@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Rob Herring
 <robh@kernel.org>, linux-efi@vger.kernel.org, devicetree@vger.kernel.org,
 conor+dt@kernel.org
References: <20261223-dmi-smbios-from-dt-v6-1-3c2a2cbee1de@kontron.com>
 <sashiko-outbox-286153@kernel.org>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.com>
In-Reply-To: <sashiko-outbox-286153@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0066.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:49::12) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|GV2PR10MB6186:EE_
X-MS-PublicTrafficType: Email
client-request-id: b43410c3-22a2-4631-8ec9-0106399cd4b8
request-id: 50a596e1-5b1d-4748-8be1-08df60f5a4f5
X-MS-Office365-Filtering-Correlation-Id: 50a596e1-5b1d-4748-8be1-08df60f5a4f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|261028144727099003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261026121527099003|261021135927099003|261022075727099003|261021130227099003|261102123227099003|261022105027099003|261021123027099003|261026135527099003|261022113327099003|261022115727099003|261026140227099003|261026130827099003|261021133027099003|4143699003|11063799006|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info:
	ngwOWHQNXRS+Cbf+6R+qtin+FlPb6mfam2Dcg7SCqEOKpycrpeJG9QZI8TM0+FXU04M7NoT5fcvFJuJ2AyPbajgVOwvJwRzdyB6aS3dKsFi7h9RF8qwxpqeCQyr/s4UOsD0XgTFTxGcUdIa9gGvRy6LNukNLbwPJ0g9Do4UTAnNSxlKksydQa51xN407s0kvA2eKKB19szmosC+KtQZHhSQDkev3wZWu0WGuu18HKUSjzLoe2JSVkd76zVcmrHYYpy13COqHL0apdKnJzpcdNkzj0blEjrG1fB2DGvWx9JIDSl0BNePzPAi7ffl9qJbRK2s43HD3X5oQ4T19iiDseMHzLSs105cAZB1VyKTsHymbeXWveC4ALWXK74nw56o/+btZ69jNAR+lonygiZonIVWGJrreHPxIQ8yAMbdPgdeyjqu0LxYefXLOZDdqNR27i1Dn8oUc+Ps9A5yKaWdO/1TA5xeKwqsBl2+M15hA19cieWgK7eU3/GMVUjapxLcP4yfBhCzr3Deej+0/DsVeTZzR8SgySi8pCF6r1JUvVbq2g3eyeyI0bUgCgCnzCKHUcZvqtWzykO+Rll8ck0zFXopzd+ULAkmbDypHKm0bYRI3bBzVOYf+8Ka6FRwOb458cw9yzdPOkfEDSTfiRJrixRRvTQ5WZzquZIRAR+IU2j0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(261028144727099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261021135927099003)(261022075727099003)(261021130227099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026135527099003)(261022113327099003)(261022115727099003)(261026140227099003)(261026130827099003)(261021133027099003)(4143699003)(11063799006)(6133799003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bEwvMzRMMGdydGRsRnhmUWhOTkhlZG9TdTFycnRNa0Z2c3BESjRFZDRRSzQx?=
 =?utf-8?B?TklaUndRNmg4eXZrY0Qvc0ZSMC8xcHNaZ1FDcnJQQk5CMUZabERPLzFTbDBR?=
 =?utf-8?B?aXg1ekVsRkNoSlRlV0R1ZVA5YzBHOGZlOFpTeXcySXlWdFpDdkJRd241Mlpo?=
 =?utf-8?B?eDNDb2ZKWXVkbzdjcU5YY1U5VFVGdUlUU0M5UFp2U1NiN1lWWGRkU1RVVjhW?=
 =?utf-8?B?UU93YVArWmlEb3pObjhMdjhXWlFpVnFrM1RoTWVwUHlPdVl1NXJxcWpaVXNo?=
 =?utf-8?B?d0R6ZFpqME9ic0NnakQ3MEhTUTVtZ1hPS2MzbGxzYXR5TkNSMEpoSFNmTTRP?=
 =?utf-8?B?aEV3cEJvTndCQi9xNE1mdCtRTnovNGE0TlRwcElZVUlMSUJJL2loMFB4clhR?=
 =?utf-8?B?azhmTlhFSitwT2h0MHRVdWdyWGkxd3lQbXZDeDZNNkpSWjlicXEwWkp3MkVV?=
 =?utf-8?B?YXJmcE1JNFljOGhzTHh1TzEwdmZiZmpCQ1o2Qm9LU2VKRThNZXFXdzNobVZt?=
 =?utf-8?B?WUs2Z0o4eDVRMkN1bmJmSC9SZGVHZE9jODBlNFMwZzNpSjlDK0QrcFRieDJV?=
 =?utf-8?B?Um5oekV2djZab01DSTVsSnN6RzFKN1ViS2d3V1dsRzJGQkMrbXN5bGhtcVBE?=
 =?utf-8?B?QWVndTBMSTB3ZmVoeVVlekxhQVZWWDJjeU42MUo3S05CYTlXUm1ZeDhtN091?=
 =?utf-8?B?eW1EOU1PVDJXVHd5ZmhaUzRWRFRhb3FoMmlFTk1TYko3SE1uWi9kOG13OE5O?=
 =?utf-8?B?QXFnNVlrZGMvTVVsWmRtMThxblJBREJGNVFEK3plZGhXWm1qa0hXOFRvc1Jk?=
 =?utf-8?B?citCYnNmSE9DQXphTHhRajlQWE1oT3RZaTZqWlIxcDB5ZFVlRGFGcnRlVkVo?=
 =?utf-8?B?ZnRYMHRzbk4zSSt3MFVvV0RVTVR2c0w2YVJtYU9TbjYzNFlHQTY1c1pQWlY3?=
 =?utf-8?B?UmJPbVZLc3RXL0J2Wnp0OHFneGhsUXB5VWNBMDBLKzRqYy9HS2gwOHYzeHJV?=
 =?utf-8?B?L0QzS3ZoOGd4Mm5laGtqU01VRGR6dG80SWZlcERkU3BCcVF6UFRYZldLZUZG?=
 =?utf-8?B?OTBrM0xvQnBkczd0Z1ZIYWlVLytnT0RoOVFIRFV6RTcvTkh5bHpMR3ozcFQy?=
 =?utf-8?B?U1ZtNmVmcW05d040MW40T0Vpd0wxUk1VdlQydm9OUDAwdWEydDE3Q2pWZ2I3?=
 =?utf-8?B?VWE1ZnVtenY4dEZBakw5SzdZaG80Rmg4UEQwWFFTb2xIVmNxd01xL0dhZDkr?=
 =?utf-8?B?bUN4N25IQWcxUXpCOGRxdTJENEtNUml6endxNmo5NUh2dHU5U2FyaVZKSjVy?=
 =?utf-8?B?N1ZPTkZIWkE3NkJqQWlFTDkxaE1GSm9GV1EwZmdGSW95TkRMQXpqcDBqZTkz?=
 =?utf-8?B?bEIzRXNtcG1tMXBvd01LRUNDNm5pak0yL0dEZDRBVG5hR1RaVHJERTQ0Z1JE?=
 =?utf-8?B?OTJuMm1pd1FjWnBjb2IramJSN0VwV2FhUkFpZ3R2NGNIMjUrcjVqUFA2aXZM?=
 =?utf-8?B?ZVdabTB6MnoyaXcwNnBFYXk0eGlnTlNKK3JQUXRXd045UFp3NGNLUUt0NjBI?=
 =?utf-8?B?OXRzOXovcmtLL1kvQjdPNXZQekZGM3lCeVlGMktQeFpWbzByak04U0dtbk5y?=
 =?utf-8?B?bWxTc014WHRFZXE5NE9vV0RYU1pTalFhZGRxd3BHSURRQW12QXdHRTV1Y2RK?=
 =?utf-8?B?dnlzL1RWM0pYaUwxeWI3ZHJaZm0zVkQ5eUdhRE5PamNXaVoreXVrS09TV0E5?=
 =?utf-8?B?ekZkY3NlRyt0T1QxMnBpSndTOG1BYnkxYzJpblk3MUxKYzdWeENPT3NraHQ3?=
 =?utf-8?B?b1hySkNtaGUxQk9VeEQxVkF2WU83OCtvRTIwa0IxQlV5Nktmc09iSlRvdnhT?=
 =?utf-8?B?QkZmc0V2ODhjTk5qbFhsT0ZzaHp3WUFuS1FqZ0I5c3ByeE8wakVraHFSY3Az?=
 =?utf-8?B?aEJjR0FlZEZZU25qOU11NCtEN0FtdW80UlB6T0RaM0lWYUJnamcvS1IrUDJy?=
 =?utf-8?B?QWxEOTNhUmxVcW5HaStKY0FrT1FhR0hlZWhvMW9UTnVXUlJ6dTBoSWNsaFpM?=
 =?utf-8?B?Y3krbWxhSGJPTE8vL1VTS25KMXNTMTA3OFVwTFFrZ3FTTUFCeDZvV1dNZ1ZM?=
 =?utf-8?B?R1ZxTkR2NlhuZjFacFRJaEVUVWpLS0xzRTRBajRybzZwNUJnSEVhZ25tMUgr?=
 =?utf-8?B?N1dmU3RPVFA1Mnk4amFGUHBMUjRDZXM5S1VmS0Y1T2J1YVluYnM2TUk3dG9V?=
 =?utf-8?B?ZmQvQzBYZkp2ZnNpdFNsc01Mc3ZwdlptRStSTnIyRmhoVEp6eUVjVG51MFZq?=
 =?utf-8?B?em96U2hUeHVuS09TWGJMNmk2VldTTkVLdjhsRFlnVVhEcGtjQTIyZThWblJW?=
 =?utf-8?Q?SJIj9/wGIIkBvCSk=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50a596e1-5b1d-4748-8be1-08df60f5a4f5
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 13:07:06.1998
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jbohkuc3DzHgneT7Z1Atdyr8iEmm40K+zhhHLHUTw6jLzrIJpH+7sJQMBQSc89Uc/4AqZ7uB8uzUU2HaC/V4zw1B0FXZNorcVj6hv6Dq05A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6186

On 23.12.26 13:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] firmware: dmi: CONFIG_DMI and dmi_setup() require EFI on
>   ARM/ARM64/RISC-V
> - [Medium] firmware: dmi: dmi_scan_from_dt() runs before DT unflattening
>   on x86
> - [Medium] firmware: dmi: 64-bit DT address truncated to 32-bit in
>   dmi_scan_from_dt()
> --
> 
> commit ab38ca3dd8dc4df97b1399d44184479cba7ef2c8
> Author: Adriana Nicolae <adriana@arista.com>
> 
> firmware: dmi: Add support for reading the SMBIOS3 entry point from DT
> 
> This commit adds dmi_scan_from_dt() to look up the physical address of
> an SMBIOS3 entry point from the /chosen/smbios3-entrypoint device tree
> property when not booted via EFI.
> 
>> diff --git a/drivers/firmware/dmi_scan.c b/drivers/firmware/dmi_scan.c
>> index a3f7dabd49554..7341f56a1b55e 100644
>> --- a/drivers/firmware/dmi_scan.c
>> +++ b/drivers/firmware/dmi_scan.c
> 
> [ ... ]
> 
>> @@ -674,6 +677,45 @@ static int __init dmi_smbios3_present(const u8 *buf)
> 
> [ ... ]
> 
>> +static bool __init dmi_scan_from_dt(void)
>> +{
>> +	char buf[SMBIOS3_ENTRY_POINT_SIZE];
>> +	const void *prop;
>> +	void __iomem *p;
>> +	u64 addr;
>> +	int len;
>> +
>> +	if (!IS_ENABLED(CONFIG_OF) || !of_chosen)
>> +		return false;
> 
> [Severity: Medium]
> Can dmi_scan_from_dt() ever find of_chosen on x86?
> 
> In arch/x86/kernel/setup.c:setup_arch(), x86_init.resources.dmi_setup()
> runs before x86_flattree_get_config() calls
> unflatten_and_copy_device_tree().  Because of_chosen is only populated
> during DT unflattening, it is always NULL here on x86, silently skipping
> the DT property on non-EFI DT-booted x86 systems.

Correct. This is not a problem in practice: non-EFI x86 systems find
SMBIOS through the legacy memory scan defined by the SMBIOS
specification, which still runs. The property is meant for non-x86
systems. v7 will note this in the commit message.

> 
>> +
>> +	prop = of_get_property(of_chosen, "smbios3-entrypoint", &len);
>> +	if (!prop || (len != sizeof(u32) && len != sizeof(u64)))
>> +		return false;
>> +
>> +	if (len == sizeof(u64))
>> +		addr = get_unaligned_be64(prop);
>> +	else
>> +		addr = get_unaligned_be32(prop);
>> +
>> +	p = dmi_early_remap(addr, SMBIOS3_ENTRY_POINT_SIZE);
> 
> [Severity: Medium]
> Can passing u64 addr directly to dmi_early_remap() silently truncate
> 64-bit DT addresses on 32-bit kernels?
> 
> When CONFIG_PHYS_ADDR_T_64BIT=n (such as 32-bit ARM without LPAE or
> RV32), dmi_early_remap() takes a 32-bit resource_size_t.  A two-cell
> address at or above 4 GiB drops its upper bits, so memcpy_fromio() reads
> an unrelated low physical address and can trigger a boot-time bus fault.
> 
> Checking that addr and addr + SMBIOS3_ENTRY_POINT_SIZE fit within
> PHYS_ADDR_MAX before remapping would avoid this.

Correct, v7 will add this check.

> 
> [ ... ]
> 
>> @@ -722,6 +764,13 @@ static void __init dmi_scan_machine(void)
>>  			dmi_available = 1;
>>  			return;
>>  		}
>> +	} else if (dmi_scan_from_dt()) {
>> +		/*
>> +		 * Not booted via EFI: the bootloader may have passed the
>> +		 * SMBIOS3 entry point in the device tree.
>> +		 */
>> +		dmi_available = 1;
>> +		return;
>>  	} else if (IS_ENABLED(CONFIG_DMI_SCAN_MACHINE_NON_EFI_FALLBACK)) {
> 
> [Severity: Medium]
> Is dmi_scan_from_dt() reachable on ARM, ARM64, or RISC-V kernels built
> with CONFIG_EFI=n?
> 
> arch/arm/Kconfig, arch/arm64/Kconfig, and arch/riscv/Kconfig still make
> config DMI depend on EFI.  Even if enabled, the only dmi_setup() callers
> on those architectures (arm_dmi_init() in arm-runtime.c and
> riscv_dmi_init() in riscv-runtime.c) are only built under CONFIG_EFI.
> 
> As a result, non-EFI DT-only kernel builds on these architectures cannot
> discover SMBIOS3 tables through this path unless the Kconfig dependency
> is relaxed (for example to EFI || OF) and the dmi_setup() initcall is
> moved out of CONFIG_EFI-gated files.

Correct. The use case is a kernel built with CONFIG_EFI=y that the
bootloader starts without EFI, e.g. via booti. Making DMI work
with CONFIG_EFI=n is out of scope for this patch. v7 will note this in
the commit message.

