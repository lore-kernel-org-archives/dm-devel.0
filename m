Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122575;
	b=M2x95LPECjjw0E0sMSKRpPC/qoaLKaSRqEL/MHTyaBy1lAPEUGmNHdBV1CaNnaEQa0aA
	 nCSwsgvh8voFkU7jQD5+r4USLJL0ME4FcxN8FviWWxn2F3LOtTrzHeEfU1NFQLogOmu2N
	 iYj9B5SfpV1hS9KsqbyRCOFNzakNMLxOa9OqIf2SSj7lQPtZDFwSVFxXo4P15XANlIsAd
	 rmJngS+EC7aJ7C7wlRYuw9FaqNkFoeOCEqTP2xgWUkFdOdLEJyf86m/ORhNGC45aZNyQp
	 oepT1PfhH45zbaaVVweeslUTMYC+m0BFtMU2YYlRm5CrKUTCc2I2XH7jeOFum6YrOhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122575;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8FvF6a7efR86m5LkykjlIeaCtpVfOgYQWu6eLBiXFY8=;
	b=1Vuj3zInE0ADGSDy8EM62jGMPRpFXmAc9FnDCGUdtaUOlVECYG1MnyoTH3ZLhZ1P9WJ2
	 zmFFbEmmwod9bP/NKpCPYCKdlw8cbQUguYaw1sQ1z2pOw19ao9DGbQFv0ftTl0u7Xhobj
	 S/UUoi2FXXy57+QUAqT1RTK2ZVuNrGCW4uhh0f7Vf0exnRh7uoCsSJSDtLWjw/BQhbmuE
	 0muztdTWSyfGNTdm08g8th6Bt8IVZiy7odNxUhzPenBd/SdGL+PPYFQXx/IV8UX0NzPzx
	 3CxSE8vznM9W/YahMF8n5gHqFB9NO+pOKC5hXopRWYYqci297/72bP0zV2cQinjLGEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=H3mxDEko;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.44
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19013044.outbound.protection.outlook.com [52.103.14.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783BE606A32C
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783BE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=H3mxDEko
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vJhF41Km5AVku1XLcxNW/U8rNssZwzHW5MiJhwMAqrCyy1gVG3mI+5Cr7vMe9Em1UElBMT33lMe/No94ySkKZuVrQwH6Jsc8ju6FReaDmFaNkjW4RyowZkWQKZ0LsnQuhziLN4vUxcD9pSXv29gYagCxqU3FFajF1HiOm6hMDRagUln829BBwCEjQhpzWtvhTpUwQ2m1vV6CIQ0be4OUeBQcl1HBm8JCUoz+nBUo0qvr7JNSmHAWbtOar9K/OlEWrv4s1RTjFs0Hijthr8aDD6kBPbE5hJp4ot0qg6gudR8BRgOZ0UGRY71z1jJAmX6wh0KQXbfrLLmv41LeGAvSGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=8FvF6a7efR86m5LkykjlIeaCtpVfOgYQWu6eLBiXFY8=;
 b=k0CrtnY+jlPEw88bMa6kYu1lkbinq3togwT0EspuaASRb/swFOBDQGeEX/x+jYnFCWtPtyZwjH4t1Lfhe4FJsj0sUSys75DGyC+LxTvR6fpuiD841jdUCq2DIlCodMzchCTFpCl9PMJ2qxh58Ho7n3wFbVAhKKFBgW8Zn2LXse9nouCACWIIjWYFETgaNwZL/pHSx+5IAZkYnzGIAgfCcKkry9fS2hYonpDMqP/PaFMhlYqe2vuc/AFItWul6sVDhp2JeX5mWuMXBdUoiboqrLb4zxzvJmMQD3lygNcpqF1ySF1aCopXRgroTCK/1i6B1mRLc80lKVPMCQANqAaBwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8FvF6a7efR86m5LkykjlIeaCtpVfOgYQWu6eLBiXFY8=;
 b=H3mxDEkoMFPy8aL91pBOqEI8viXnnokuPnisytBsfKbcXnm2oeSx6YpRKwsd8LEbOhDw8lY3Oe/7lRjnvWrPCLo45w7I4PWgYEq+rrykKoQfkJJe1L9c0Z+yYGX/JNq2D+ugcnayModRJNcPUf8ZrRLbzMXTj/3ZOOSC5ipevyP+ypxvUz1jeQwagKkOquOLCf2fnN160+rsBqNeIzqzx+QG1c50As2UEhNhSk2WfJjvxDhJnHrBvAM3CdaX6ovn0X9dQwk0ZpPqlN1Hj86Dz6kH/s9M1he+xuwSiJvuPOh5VtSQRZdrh1D6ZLfu8ZngJCaR5vo7F2AhwEyvd5HV0w==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DS6PR05MB356047.namprd05.prod.outlook.com (2603:10b6:8:529::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:56:11 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 10:56:11 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Yingjie Wang
	<x-professor@outlook.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH 1/3] dm zoned: do not update metadata state from an invalid
 superblock
Thread-Topic: [PATCH 1/3] dm zoned: do not update metadata state from an
 invalid superblock
Thread-Index: AQHdgYKTYHYAgwCG20KIQSvsVp87OQ==
Date: Tue, 1 Dec 2026 10:56:11 +0000
Message-ID: <20261201105609.117158-1-x-professor@outlook.com>
References: <20261201105558.117053-1-x-professor@outlook.com>
In-Reply-To: <20261201105558.117053-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DS6PR05MB356047:EE_
x-ms-office365-filtering-correlation-id: af2df125-caa2-486c-e96c-08df4f99b61f
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|22091999003|24021099003|24121999003|12121999013|4140399003|25010399006|38102599003|31061999003|19110799012|8060799015|8062599012|21061999006|41001999006|51005399006|40105399003|26121999007|102099032|3412199025|440099028|1710799026;
x-microsoft-antispam-message-info:
 =?utf-8?B?SXU3WHdmSHk4NDNNdTVuQkJJZWtmY2lyc1BZMlFzMENOM0NLczZKSnVpaWVD?=
 =?utf-8?B?L3JhaTRnci82UEdYZ09sQ09ST1ZaNWtzb2JUeldhMm5HMFQydi9UeCtXTk9D?=
 =?utf-8?B?Uyt4blB5WlJ1QVBqaFMxeGVYejZ4eGFMZVhTMmowQ2YwYkpSdDVXeTBUa2Qr?=
 =?utf-8?B?TkFWSXZhd3lXdkNMNU1UVSttTDVoSVozWU9YekRCVTBCVVJVK2pZOTlFWkdZ?=
 =?utf-8?B?WEJrWXM2NExHMVcxT2VWWUdGL2lTc1czMXhBcXZpcWpsY3orZkEwaXV0NFpF?=
 =?utf-8?B?YVpaZlJDR2VPODNPUVpRTVhZNkFCMTlwYjZJd3NNUlV5TEhvZ2pkZ0dEYnRh?=
 =?utf-8?B?Qm5MUFlTNWxTTjB6SE1OQ213YkJCbDFMVHJ1TzlGRjNQWWhFRjVBdEsyK0NJ?=
 =?utf-8?B?MndLMUYyQS9Cd1E3dlArSENtTVdhSFdqbzR5REY4bmkwMENVTTYrUnRsb0hi?=
 =?utf-8?B?Y3hFNG5QUHJFWUNTK1JDNkVBUVpCeFp4RzRzUzNDK2VPQm1YakxqcmVWYTJM?=
 =?utf-8?B?S3JKRlBHMUIyWDZhNnFBMlVycXRISFZYbUp1L3lBdyt1NHNNTHRlVy9WUXMy?=
 =?utf-8?B?MS9FbXhmd1BHbnNPZDRQUEZLa0VqcEpwTjd4ajl0RjZnNHp0V0JlOXJLaHVw?=
 =?utf-8?B?SDMwNS9VYWxsKzB6cVBCbDVtY1FENllJRXNIZ2dkSHZyZkdrY3B4Q3lmSlRs?=
 =?utf-8?B?NEw0RWJEZVBYSW9WL2ltbmd5OEpqOWtoaXlhSUExNlJtNEFOSitXOVVvR0tM?=
 =?utf-8?B?S0dFekFoSklRdFdOK3NpRTZDdUN2cVBEZ0FUdEcxVWYvUTBqaFhkRDFFK1lk?=
 =?utf-8?B?SEtyUjBPaDhhazYxWU1XKzR6TGdxQjN4cURRaWovWEhYV3ZQaW8ybEFxbHZn?=
 =?utf-8?B?Vk5xQ3BPOXh1VEl6VXA4ck1rREZIVDZCWC9NdC9KcWNDaVE5RkpNb3VrUjBP?=
 =?utf-8?B?TityalFSb2JXVUozL21oczZwc1hNTUM1Um1ieUw3aS9hYjBOMVBWcnpPaERQ?=
 =?utf-8?B?dE5USHFWemtBemVaaGNTMWpXT0cxUG9oM09hRStGcHpLT2xVdk5jcHZJTXFF?=
 =?utf-8?B?bmFaUFZMZ2gwSXZoNUFsM2oranZHUzQ0UlJLcVI4alFIZG1JZStsU3RKbnhV?=
 =?utf-8?B?WFlyQm9aYXAydDJNRXlpME1VN1NpRjNGUlJlVjFWNXpGS1lSWDhFeWFKUXZh?=
 =?utf-8?B?NHdQZnp3U2ZIUkErSHZmdnREZEVDcDBITWhwZDZ1QTE1ejRheHlibHZsVHd2?=
 =?utf-8?B?elJaSXl2bnRKTGpmbXJqUkV5NG9Ha3htUVJVb29sY1prZ2Y0ZzhOQjF5TFFC?=
 =?utf-8?B?YTRpMWtKanhsbTJBckRzdWxveHNXZlJqRDJzcGJUUE9CWVMvb1h3Z3NDb0RZ?=
 =?utf-8?B?TGZRRVA0WmVIOUJYKzlCbGpma0RXdEZiTXNleG0xWERNc2o3SjZYVEN0UWVL?=
 =?utf-8?B?MkV4QmlFeU56MDZrM3BrWGZRL0lXdmplYlhBYzRrVGxGNEg3K2xHTTRDUERm?=
 =?utf-8?B?MHExNzdYTUkyc29DcS9zcHJVekNSdmpXV0ZlcCtyNVBYZ2pOcHZhaGZiZ2Rt?=
 =?utf-8?Q?w1HoCRRg1QKx9ZasbK2pLhNuHwOd/EREwnN6oEjVOUn8Ze?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TDAzbEdvMVVYU1hHbGIvQi9vVWNOMmxtY1BDMngzWDFFb21kTlVabU5WWUEy?=
 =?utf-8?B?T0RnSkNhZURrU3dGNmRLTzhoWnI1Vzh4Nm9pTG9jS0I4anh0YURyUkxPN1RE?=
 =?utf-8?B?QWw1WFUvWTFmbGlFVkx6S1hZamxSeDI4WkNhSWNnYlVJYmNiTzJKbnA4Qmg3?=
 =?utf-8?B?emFtQUM3M0s4cUJYbE15WHJuRWxMamxZckxYTFdtT0V5elYwdUJGMTY5akJB?=
 =?utf-8?B?d0FtUXN6MktvMnNCQXhqaHlXaXlFQlhWRDhkYzBFUEl0UEFnVEZOcHVQTFJM?=
 =?utf-8?B?L3NNUkNDSDB1TDFYSVBmYTAzaDVoZC9uSGg1RisrMzFKUVRkMU90RFlyOVBC?=
 =?utf-8?B?aFl6L3FKeUR5c2QxQ1A4QzJlZjRCS0hLTElwajFwYlBSdjFPd2g4MmJLTUN6?=
 =?utf-8?B?VGphN0ZnYlRhS2oyMlNpcUlQb0pHcUM5QmN5dXhaYS9yVlgvMTJmczV0RytJ?=
 =?utf-8?B?d2JEdXp2MytqNTgrWWZtOThCdHB6bnhwNjJFWW45c3NNMko1aFBLbi9Cb3Np?=
 =?utf-8?B?WHh2VnVDeG5wMnZIazROUExNaHVDUVFHOXBTN055YWhvQkhLUTlUOGJySm12?=
 =?utf-8?B?QTJSL2dxNW5PaWxxeDc3QlNMWWpITEp5SE1VZjBIcldlLzVGcEorK2djR3Bm?=
 =?utf-8?B?eVVUeUxISVBpeGxYQkRiZFRIVDlWNlFzZXNRVFhmejRkUFFVYkZRQ24rQlU4?=
 =?utf-8?B?REU2Q1Z0RDA4a2h0RThpR3dXRnVVSXdxREVzQXBma0ttZllTMzFZSG9zYjNL?=
 =?utf-8?B?MHc4TU1NQTFDakhuWFZyMGNMazNvNUljcUJScElUUmt4djZrWFZBR1FNVE5w?=
 =?utf-8?B?SlgvL3g0WnZqc0p6VjlubWdtc1RzOWF1MGtBb01LYlJ1M3BMcitaUmFjQlp4?=
 =?utf-8?B?QVZHUzRZMnFtejdiY2phR2taRUIrY25ROTdYK2J6bzRjclBQTFM2dE04eHdD?=
 =?utf-8?B?VkFadCtSTjlSblRDYTVPZ3QxbUpqcG5BRHVZSE55YnQyVjVIdUtKcjhES2Zo?=
 =?utf-8?B?R25VZUF0OVJYTEZaeVpkVVJTcHBHbndzNklrbm50NW1DTW9IVEtISEJDU0hy?=
 =?utf-8?B?bGRYVnpRb2MzZlFncStxVDVYb1ZwVzhDU0Y0MStpQkd5cHRySjBHbHh2NC9o?=
 =?utf-8?B?aHhTT3dsdWNFWEw1dlNTVkJwOHVNVHd0SlVTU0J1K2xOaWorVkY3SVJENTJX?=
 =?utf-8?B?S0hkMkhGeUwrNGE5S3pKVVZ2MURzdTVXK256Zkp0RlF2TU1aOTNYOFlxSnNN?=
 =?utf-8?B?NEpKcUV5L0NZUTRvRVFEd3pDLzZ4V2cvMDBTUklEcmNQTmZ2SFZRVHJDd0JO?=
 =?utf-8?B?TTdnSDJKa1FTVHVYTDZCY1BFYnFOL1kwSy80empBYzJJVmM1MlBTUjhiWGFh?=
 =?utf-8?B?Z1p6dS9tcWtBRENIemhCSXlxRmxBa3JmZjMreUp0Z2JjNE5UT0lyTHFzZ0Rx?=
 =?utf-8?B?SlBDdUFGRFF1M090WFU1UEc2NnhCdXlYV0FNMmluSzNmcTI1ZlFHRmp4cU5C?=
 =?utf-8?B?V1hOR2tHcm5JTVEzTFRRWk14VzcvdEFsQ1Y4dnpxbDREZ2xjeW52SXJGWVVD?=
 =?utf-8?B?bitYTkdJbzROVXhrZno5UlV6aUc1TkRHRUZxSTFZenEyR3U4MmhoVkZDVnBG?=
 =?utf-8?B?UkdjVVNKc3dBK3BLZG9IcnBTenJESjJ6eWZlS3BodTBOaTg4N3laSVNiV0tl?=
 =?utf-8?B?b2xxbVFnMS9zR0F5Mnh4M1krUmtVV1J5Z2xiUEEwL3dubE9qcmRDbVpVRkds?=
 =?utf-8?B?Z29tRFZlcHhnOHpiVTNvOUpuQlVaTHR5ZHVRU0xmaS9EODU2OXRwOWpJWFow?=
 =?utf-8?B?cm9Uay9OL1BWWTFpTUV2R1paM3lES2lVY1R0a0FheEpyNVpoZG1ObWxITm90?=
 =?utf-8?Q?kl+E3nWFylFfg?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: af2df125-caa2-486c-e96c-08df4f99b61f
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 10:56:11.3637
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR05MB356047

ZG16X2NoZWNrX3NiKCkgc3RvcmVzIHRoZSB2ZXJzaW9uLCBVVUlEcyBhbmQgbGFiZWwgb2YgYSBz
dXBlcmJsb2NrCmJlZm9yZSBpdCBoYXMgZmluaXNoZWQgdmFsaWRhdGluZyBpdC4gIElmIHRoZSBz
dXBlcmJsb2NrIGlzIHRoZW4KcmVqZWN0ZWQsIHptZCBhbmQgdGhlIGRldmljZSBhcmUgbGVmdCB3
aXRoIHRoZSB2YWx1ZXMgaXQgY29udGFpbmVkLgoKSWYgdGhlIHNlY29uZGFyeSBzdXBlcmJsb2Nr
IGlzIGludmFsaWQsIGl0IGlzIHJlY292ZXJlZCBmcm9tIHRoZSBwcmltYXJ5Cm9uZSB1c2luZyB0
aGVzZSB2YWx1ZXMsIGFuZCB0aGUgbmV4dCBtZXRhZGF0YSBmbHVzaCB3cml0ZXMgdGhlbSB0byB0
aGUKcHJpbWFyeSBzdXBlcmJsb2NrLCB0b28uICBGb3IgZXhhbXBsZToKCiAtIElmIHRoZSBzZWNv
bmRhcnkgc3VwZXJibG9jayBoYXMgYSBiYWQgY2hlY2tzdW0gYW5kIGEgdmVyc2lvbiBvZiAxLAog
ICBib3RoIHN1cGVyYmxvY2tzIGJlY29tZSB2ZXJzaW9uIDEsIGFuZCB0aGUgdGVydGlhcnkgc3Vw
ZXJibG9ja3MgYXJlCiAgIG5vdCBjaGVja2VkIGFueW1vcmUuCgogLSBJZiBpdCBoYXMgbm8gZGV2
aWNlIFVVSUQsIHRoZSBkZXZpY2UgVVVJRCBpcyBjbGVhcmVkIGluIGJvdGgKICAgc3VwZXJibG9j
a3MuICBCb3RoIGFyZSBpbnZhbGlkIHRoZW4sIGFuZCB0aGUgdGFibGUgY2Fubm90IGJlIGxvYWRl
ZAogICBhbnltb3JlLgoKQ29udmVyc2VseSwgaWYgdGhlIHByaW1hcnkgc3VwZXJibG9jayBpcyBy
ZWplY3RlZCBhZnRlciBpdHMgVVVJRCBhbmQKbGFiZWwgd2VyZSBzdG9yZWQsIGEgdmFsaWQgc2Vj
b25kYXJ5IHN1cGVyYmxvY2sgaXMgcmVqZWN0ZWQsIHRvbywgaWYKdGhlc2UgYXJlIGRpZmZlcmVu
dCwgYW5kIHRoZSB2b2x1bWUgaXMgbm90IHJlY292ZXJlZC4KClVzZSBsb2NhbCB2YXJpYWJsZXMg
ZHVyaW5nIHZhbGlkYXRpb24gYW5kIG9ubHkgdXBkYXRlIHptZCBhbmQgdGhlCmRldmljZSBvbmNl
IHRoZSBzdXBlcmJsb2NrIGlzIGtub3duIHRvIGJlIHZhbGlkLgoKRml4ZXM6IGJkNWM0MDMxM2Ex
NCAoImRtIHpvbmVkOiBtZXRhZGF0YSB2ZXJzaW9uIDIiKQpDYzogc3RhYmxlQHZnZXIua2VybmVs
Lm9yZwpTaWduZWQtb2ZmLWJ5OiBZaW5namllIFdhbmcgPHgtcHJvZmVzc29yQG91dGxvb2suY29t
PgotLS0KIGRyaXZlcnMvbWQvZG0tem9uZWQtbWV0YWRhdGEuYyB8IDM4ICsrKysrKysrKysrKysr
KysrKysrLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAyMiBpbnNlcnRpb25zKCspLCAx
NiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL21kL2RtLXpvbmVkLW1ldGFkYXRh
LmMgYi9kcml2ZXJzL21kL2RtLXpvbmVkLW1ldGFkYXRhLmMKaW5kZXggNjg3NTczYmJjMDkxLi5h
NmI4MzcyMDEwZDggMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbWQvZG0tem9uZWQtbWV0YWRhdGEuYwor
KysgYi9kcml2ZXJzL21kL2RtLXpvbmVkLW1ldGFkYXRhLmMKQEAgLTk3NSw3ICs5NzUsNyBAQCBz
dGF0aWMgaW50IGRtel9jaGVja19zYihzdHJ1Y3QgZG16X21ldGFkYXRhICp6bWQsIHN0cnVjdCBk
bXpfc2IgKmRzYiwKIAlzdHJ1Y3QgZG16X3N1cGVyICpzYiA9IGRzYi0+c2I7CiAJc3RydWN0IGRt
el9kZXYgKmRldiA9IGRzYi0+ZGV2OwogCXVuc2lnbmVkIGludCBucl9tZXRhX3pvbmVzLCBucl9k
YXRhX3pvbmVzLCBpOwotCXUzMiBjcmMsIHN0b3JlZF9jcmM7CisJdTMyIGNyYywgc3RvcmVkX2Ny
YywgdmVyc2lvbjsKIAl1NjQgZ2VuLCBzYl9ibG9jazsKIAogCWlmIChsZTMyX3RvX2NwdShzYi0+
bWFnaWMpICE9IERNWl9NQUdJQykgewpAQCAtOTg0LDEzICs5ODQsMTMgQEAgc3RhdGljIGludCBk
bXpfY2hlY2tfc2Ioc3RydWN0IGRtel9tZXRhZGF0YSAqem1kLCBzdHJ1Y3QgZG16X3NiICpkc2Is
CiAJCXJldHVybiAtRU5YSU87CiAJfQogCi0Jem1kLT5zYl92ZXJzaW9uID0gbGUzMl90b19jcHUo
c2ItPnZlcnNpb24pOwotCWlmICh6bWQtPnNiX3ZlcnNpb24gPiBETVpfTUVUQV9WRVIpIHsKKwl2
ZXJzaW9uID0gbGUzMl90b19jcHUoc2ItPnZlcnNpb24pOworCWlmICh2ZXJzaW9uID4gRE1aX01F
VEFfVkVSKSB7CiAJCWRtel9kZXZfZXJyKGRldiwgIkludmFsaWQgbWV0YSB2ZXJzaW9uIChuZWVk
ZWQgJWQsIGdvdCAlZCkiLAotCQkJICAgIERNWl9NRVRBX1ZFUiwgem1kLT5zYl92ZXJzaW9uKTsK
KwkJCSAgICBETVpfTUVUQV9WRVIsIHZlcnNpb24pOwogCQlyZXR1cm4gLUVJTlZBTDsKIAl9Ci0J
aWYgKHptZC0+c2JfdmVyc2lvbiA8IDIgJiYgdGVydGlhcnkpIHsKKwlpZiAodmVyc2lvbiA8IDIg
JiYgdGVydGlhcnkpIHsKIAkJZG16X2Rldl9lcnIoZGV2LCAiVGVydGlhcnkgc3VwZXJibG9ja3Mg
YXJlIG5vdCBzdXBwb3J0ZWQiKTsKIAkJcmV0dXJuIC1FSU5WQUw7CiAJfQpAQCAtMTAxMSwyOSAr
MTAxMSwyNyBAQCBzdGF0aWMgaW50IGRtel9jaGVja19zYihzdHJ1Y3QgZG16X21ldGFkYXRhICp6
bWQsIHN0cnVjdCBkbXpfc2IgKmRzYiwKIAkJCSAgICBzYl9ibG9jaywgKHU2NClkc2ItPnpvbmUt
PmlkIDw8IHptZC0+em9uZV9ucl9ibG9ja3Nfc2hpZnQpOwogCQlyZXR1cm4gLUVJTlZBTDsKIAl9
Ci0JaWYgKHptZC0+c2JfdmVyc2lvbiA+IDEpIHsKLQkJdXVpZF90IHNiX3V1aWQ7CisJaWYgKHZl
cnNpb24gPiAxKSB7CisJCXV1aWRfdCBzYl91dWlkLCBkZXZfdXVpZDsKIAogCQlpbXBvcnRfdXVp
ZCgmc2JfdXVpZCwgc2ItPmRtel91dWlkKTsKIAkJaWYgKHV1aWRfaXNfbnVsbCgmc2JfdXVpZCkp
IHsKIAkJCWRtel9kZXZfZXJyKGRldiwgIk5VTEwgRE0tWm9uZWQgdXVpZCIpOwogCQkJcmV0dXJu
IC1FTlhJTzsKLQkJfSBlbHNlIGlmICh1dWlkX2lzX251bGwoJnptZC0+dXVpZCkpIHsKLQkJCXV1
aWRfY29weSgmem1kLT51dWlkLCAmc2JfdXVpZCk7Ci0JCX0gZWxzZSBpZiAoIXV1aWRfZXF1YWwo
JnptZC0+dXVpZCwgJnNiX3V1aWQpKSB7CisJCX0gZWxzZSBpZiAoIXV1aWRfaXNfbnVsbCgmem1k
LT51dWlkKSAmJgorCQkJICAgIXV1aWRfZXF1YWwoJnptZC0+dXVpZCwgJnNiX3V1aWQpKSB7CiAJ
CQlkbXpfZGV2X2VycihkZXYsICJtaXNtYXRjaGluZyBETS1ab25lZCB1dWlkLCBpcyAlcFVsIGV4
cGVjdGVkICVwVWwiLAogCQkJCSAgICAmc2JfdXVpZCwgJnptZC0+dXVpZCk7CiAJCQlyZXR1cm4g
LUVOWElPOwogCQl9Ci0JCWlmICghc3RybGVuKHptZC0+bGFiZWwpKQotCQkJbWVtY3B5KHptZC0+
bGFiZWwsIHNiLT5kbXpfbGFiZWwsIEJERVZOQU1FX1NJWkUpOwotCQllbHNlIGlmIChtZW1jbXAo
em1kLT5sYWJlbCwgc2ItPmRtel9sYWJlbCwgQkRFVk5BTUVfU0laRSkpIHsKKwkJaWYgKHN0cmxl
bih6bWQtPmxhYmVsKSAmJgorCQkgICAgbWVtY21wKHptZC0+bGFiZWwsIHNiLT5kbXpfbGFiZWws
IEJERVZOQU1FX1NJWkUpKSB7CiAJCQlkbXpfZGV2X2VycihkZXYsICJtaXNtYXRjaGluZyBETS1a
b25lZCBsYWJlbCwgaXMgJXMgZXhwZWN0ZWQgJXMiLAogCQkJCSAgICBzYi0+ZG16X2xhYmVsLCB6
bWQtPmxhYmVsKTsKIAkJCXJldHVybiAtRU5YSU87CiAJCX0KLQkJaW1wb3J0X3V1aWQoJmRldi0+
dXVpZCwgc2ItPmRldl91dWlkKTsKLQkJaWYgKHV1aWRfaXNfbnVsbCgmZGV2LT51dWlkKSkgewor
CQlpbXBvcnRfdXVpZCgmZGV2X3V1aWQsIHNiLT5kZXZfdXVpZCk7CisJCWlmICh1dWlkX2lzX251
bGwoJmRldl91dWlkKSkgewogCQkJZG16X2Rldl9lcnIoZGV2LCAiTlVMTCBkZXZpY2UgdXVpZCIp
OwogCQkJcmV0dXJuIC1FTlhJTzsKIAkJfQpAQCAtMTA0Niw3ICsxMDQ0LDcgQEAgc3RhdGljIGlu
dCBkbXpfY2hlY2tfc2Ioc3RydWN0IGRtel9tZXRhZGF0YSAqem1kLCBzdHJ1Y3QgZG16X3NiICpk
c2IsCiAJCQlpZiAoZ2VuICE9IDApCiAJCQkJZG16X2Rldl93YXJuKGRldiwgIkludmFsaWQgZ2Vu
ZXJhdGlvbiAlbGx1IiwKIAkJCQkJICAgIGdlbik7Ci0JCQlyZXR1cm4gMDsKKwkJCWdvdG8gdmFs
aWQ7CiAJCX0KIAl9CiAKQEAgLTExMDMsNiArMTEwMSwxNCBAQCBzdGF0aWMgaW50IGRtel9jaGVj
a19zYihzdHJ1Y3QgZG16X21ldGFkYXRhICp6bWQsIHN0cnVjdCBkbXpfc2IgKmRzYiwKIAl6bWQt
Pm5yX21ldGFfem9uZXMgPSBucl9tZXRhX3pvbmVzOwogCXptZC0+bnJfZGF0YV96b25lcyA9IG5y
X2RhdGFfem9uZXM7CiAKK3ZhbGlkOgorCXptZC0+c2JfdmVyc2lvbiA9IHZlcnNpb247CisJaWYg
KHZlcnNpb24gPiAxKSB7CisJCWltcG9ydF91dWlkKCZ6bWQtPnV1aWQsIHNiLT5kbXpfdXVpZCk7
CisJCW1lbWNweSh6bWQtPmxhYmVsLCBzYi0+ZG16X2xhYmVsLCBCREVWTkFNRV9TSVpFKTsKKwkJ
aW1wb3J0X3V1aWQoJmRldi0+dXVpZCwgc2ItPmRldl91dWlkKTsKKwl9CisKIAlyZXR1cm4gMDsK
IH0KIAotLSAKMi40My4wCgo=
